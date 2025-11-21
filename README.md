# Yolo_Project
Vehicle_Software_Engineering

# docker build

docker build -t guswnshj/yolo .

# Train Image

docker run -v "$(pwd)":/output guswnshj/yolo https://upload.wikimedia.org/wikipedia/commons/3/3b/SBB_Re_450_097_ZKB_Nachtnetz.jpg


# Coffee Cup Image

docker run -v "$(pwd)":/output guswnshj/yolo https://upload.wikimedia.org/wikipedia/commons/4/45/A_small_cup_of_coffee.JPG


## Add

호스트와 컨테이너 간의 파일 공유를 위해 `-v` 옵션을 사용하여 결과 이미지를 호스트에서 바로 확인할 수 있게 만들었습니다.
`detect.sh` 스크립트를 통해 가중치 파일 다운로드와 객체 탐지 실행을 자동화하여, 컨테이너 실행 시 인자만 전달하면 되도록 구성했습니다.
