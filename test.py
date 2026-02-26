import socket

UDP_IP = "192.168.1.50"
UDP_PORT = 2000
MESSAGE = b"Hello, World!!"

sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)

print("UDP target IP: %s" % UDP_IP)
print("UDP target port: %s" % UDP_PORT)

from time import sleep
for i in range(100):
    print("message: %s" % MESSAGE)
    sock.sendto(MESSAGE, (UDP_IP, UDP_PORT))
    sleep(1)
