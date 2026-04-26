#include <iostream>

int bisectionMethod(int n)
{
	if (n < 2) return n;
	int low = 0;
	int high = n;
	int res = 0;
	while (low <= high)
	{
		int mid = (low + high) / 2;
		if (mid * mid <= n)
		{
			res = mid;
			low = mid + 1;
		}
		else
		{
			high = mid - 1;
		}
	}
	return res;
}

int bitwiseMethod(int n)
{
	int res = 0;
	int bit = 1 << 30;	// maximum possible for 32 bit integer
	while (bit > n)
	{
		bit >>= 2;
	}
	while (bit != 0)
	{
		if (n >= (res + bit))
		{
			n -= (res + bit);
			res = (res >> 1) + bit;
		}
		else
		{
			res >>= 1;
		}
		bit >>= 2;
	}
	return res;
}

int newtonMethod(int n)
{
	if (n < 2) return n;
	long x = n;
	long y = (x + 1) / 2;
	while (y < x)
	{
		x = y;
		y = (x + n / x) / 2;
	}
	return (int)x;
}

int main() {
	int n;
	std::cout << "Enter an integer: ";
	std::cin >> n;
	
	std::cout << "Result of Bisection Method is: " << bisectionMethod(n) << '\n';
	
	std::cout << "Result of Bitwise Method is: " << bitwiseMethod(n) << '\n';
	
	std::cout << "Result of Newton's Method is: " << newtonMethod(n) << '\n';
	
	return 0;
}
