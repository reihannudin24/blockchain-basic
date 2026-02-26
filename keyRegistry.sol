contract SimpleStorage {

    // Variabel state
    uint256 private storedData;

    // Event
    event DataChange(uint256 newValue);

    // Modifier
    modifier onlyIfNotZero(uint256 _value){
        require(_value != 0, "Value must not be zero");
        _;
    }

    // Function to set the value
    function set(uint256 _value) public onlyIfNotZero(_value) {
        storedData = _value;
        emit DataChange(_value);
    }

    // Function to get the value
    function get() public view returns (uint256) {
        return storedData;
    }

    // Struct example (Diperbarui)
    struct User {
        uint256 id;
        string name;
        uint256 value; // <-- Tambahan variabel baru untuk menyimpan value
    }

    // Mapping example
    mapping(uint256 => User) public users;

    // Function to add a user (Diperbarui)
    function addUser(uint256 _id, string memory _name, uint256 _value) public {
        // <-- Kita masukin parameter _value ke dalam struct
        users[_id] = User(_id, _name, _value); 
    }

    // Function to get a user
    function getUser(uint256 _id) public view returns (User memory) {
        return users[_id];
    }
}