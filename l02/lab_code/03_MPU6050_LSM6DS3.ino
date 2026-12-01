#include <Wire.h>
#include <Adafruit_MPU6050.h>
#include <Adafruit_Sensor.h>
#include <LSM6DS3.h> // Official Seeed Studio Grove Library

Adafruit_MPU6050 mpu;
// Instantiate Grove LSM6DS3: Mode is I2C (0), Address is 0x6A
LSM6DS3 groveLSM(I2C_MODE, 0x6A); 

const uint8_t MPU6050_ADDR = 0x68;
const uint8_t MPU6050_DATA_REG = 0x3B; // Base register for Accel X High byte

void setup() {
  Serial.begin(115200);
  while (!Serial) delay(10); 

  Serial.println("Initializing and Configuring Parallel IMUs (Raw 16-bit)...");

  // 1. Initialize & Configure MPU6050 via Adafruit Library
  if (!mpu.begin(MPU6050_ADDR)) {
    Serial.println("Failed to find MPU6050 chip!");
    while (1) delay(10);
  }
  mpu.setAccelerometerRange(MPU6050_RANGE_16_G);   // Hardware set to 4G
  mpu.setGyroRange(MPU6050_RANGE_250_DEG);       // Hardware set to 500 DPS
  mpu.setFilterBandwidth(MPU6050_BAND_260_HZ);
  mpu.setSampleRateDivisor(9);

  Serial.println("MPU6050 Configured! (4G, 500 DPS; 100 Hz ODR; 44Hz BW)");

  // 2. Configure Grove LSM6DS3 settings FIRST
  groveLSM.settings.accelRange = 16;              // Hardware set to 4G
  groveLSM.settings.gyroRange = 500;             // Hardware set to 500 DPS
  groveLSM.settings.accelSampleRate = 104;
  groveLSM.settings.gyroSampleRate = 104;
  groveLSM.settings.accelBandWidth = 50;
  groveLSM.settings.gyroBandWidth = 50;
  
  // 3. Initialize Grove LSM6DS3 (applies the settings above)
  if (groveLSM.begin() != 0) {
    Serial.println("Failed to find Grove LSM6DS3 chip!");
    while (1) delay(10);
  }
  Serial.println("Grove LSM6DS3 Configured & Found! (4G, 500 DPS)");
  
  Serial.println("\n--- RAW 16-BIT INTEGER DATA ---");
  Serial.println("MPU_AX,MPU_AY,MPU_AZ,MPU_GX,MPU_GY,MPU_GZ | LSM_AX,LSM_AY,LSM_AZ,LSM_GX,LSM_GY,LSM_GZ");
}

void loop() {
  // --- 1. DIRECT WIRE READ FOR MPU6050 RAW VALUES ---
  // Request 14 sequential data bytes starting from register 0x3B (Accel X High)
  Wire.beginTransmission(MPU6050_ADDR);
  Wire.write(MPU6050_DATA_REG);
  Wire.endTransmission(false);
  Wire.requestFrom(MPU6050_ADDR, (uint8_t)14);

  // Shift and combine High and Low bytes to make signed 16-bit integers
  int16_t mpuAX = (Wire.read() << 8) | Wire.read();
  int16_t mpuAY = (Wire.read() << 8) | Wire.read();
  int16_t mpuAZ = (Wire.read() << 8) | Wire.read();
  int16_t mpuTempRaw = (Wire.read() << 8) | Wire.read(); // Skip / Unused
  int16_t mpuGX = (Wire.read() << 8) | Wire.read();
  int16_t mpuGY = (Wire.read() << 8) | Wire.read();
  int16_t mpuGZ = (Wire.read() << 8) | Wire.read();

  // --- 2. READ GROVE LSM6DS3 RAW VALUES ---
  int16_t lsmAX = groveLSM.readRawAccelX();
  int16_t lsmAY = groveLSM.readRawAccelY();
  int16_t lsmAZ = groveLSM.readRawAccelZ();
  
  int16_t lsmGX = groveLSM.readRawGyroX();
  int16_t lsmGY = groveLSM.readRawGyroY();
  int16_t lsmGZ = groveLSM.readRawGyroZ();

  // --- 3. PRINT DATA SIDE-BY-SIDE ---
  // MPU6050 Raw Stream
  Serial.print(mpuAX); Serial.print(",");
  Serial.print(mpuAY); Serial.print(",");
  Serial.print(mpuAZ); Serial.print(" | ");
  Serial.print(mpuGX); Serial.print(",");
  Serial.print(mpuGY); Serial.print(",");
  Serial.print(mpuGZ);
  
  Serial.print("   ||   ");
  
  // Grove LSM6DS3 Raw Stream
  Serial.print(lsmAX); Serial.print(",");
  Serial.print(lsmAY); Serial.print(",");
  Serial.print(lsmAZ); Serial.print(" | ");
  Serial.print(lsmGX); Serial.print(",");
  Serial.print(lsmGY); Serial.print(",");
  Serial.println(lsmGZ);

  delay(100); 
}
