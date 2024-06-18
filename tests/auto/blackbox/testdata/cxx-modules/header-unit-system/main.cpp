import <cstdio>;
import <vector>;

int main()
{
    std::vector<int> v{1, 2, 3};
    return std::printf("%d\n", static_cast<int>(v.size())) > 0 ? 0 : 1;
}
