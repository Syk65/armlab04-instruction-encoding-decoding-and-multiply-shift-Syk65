all: multiplyTwoWays mlaExample addWithShift

multiplyTwoWays: multiplyTwoWays.s
		gcc multiplyTwoWays.s -o multiplyTwoWays -lc

mlaExample: mlaExample.s
		gcc mlaExample.s -o mlaExample -lc

addWithShift: addWithShift.s
		gcc addWithShift.s -o addWithShift -lc

clean:
		rm -f multiplyTwoWays mlaExample addWithShift
