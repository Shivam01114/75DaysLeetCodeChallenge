
class Solution {
public:
    int sumSubarrayMins(vector<int>& arr) {
        int n = arr.size();
        vector<int> ps(n), ns(n);
        stack<int> st;

        for (int i = 0; i < n; i++) {
            while (!st.empty() && arr[st.top()] >= arr[i])
                st.pop();
            if (st.empty())
                ps[i] = i + 1;
            else
                ps[i] = i - st.top();
            st.push(i);
        }

        while (!st.empty())
            st.pop();
        for (int i = n - 1; i >= 0; i--) {
            while (!st.empty() && arr[st.top()] > arr[i])
                st.pop();
            if (st.empty())
                ns[i] = n - i;
            else
                ns[i] = st.top() - i;
            st.push(i);
        }

        long long ans = 0;
        int mod = 1e9 + 7;
        for (int i = 0; i < n; i++) {
            long long mini = 1LL * arr[i] * ps[i] * ns[i];
            ans = (ans + mini) % mod;
        }

        return (int)ans;
    }
};
