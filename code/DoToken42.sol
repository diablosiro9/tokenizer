// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title DoToken42
 * @author Votre login 42
 * @notice Token ERC-20 déployé sur Ethereum Sepolia Testnet
 *         dans le cadre du projet Tokenizer de l'école 42.
 * @dev Implémentation manuelle du standard ERC-20, sans dépendance externe.
 *      Fonctionnalités : transfer, approve, transferFrom, mint (owner), burn.
 */
contract DoToken42 {

    // -------------------------------------------------------------------------
    // Métadonnées du token
    // -------------------------------------------------------------------------

    /// @notice Nom complet du token (contient "42" comme requis par le sujet)
    string public name = "DoToken42";

    /// @notice Symbole / ticker affiché sur les explorateurs
    string public symbol = "DO42";

    /// @notice Nombre de décimales — 18 est la valeur standard ERC-20
    uint8 public decimals = 18;

    /// @notice Offre totale de tokens en circulation
    uint256 public totalSupply;

    /// @notice Propriétaire du contrat — seul autorisé à appeler mint()
    address public owner;

    // -------------------------------------------------------------------------
    // Mappings
    // -------------------------------------------------------------------------

    /// @dev Solde de chaque adresse
    mapping(address => uint256) private _balances;

    /// @dev Montant autorisé : _allowances[owner][spender] = montant
    mapping(address => mapping(address => uint256)) private _allowances;

    // -------------------------------------------------------------------------
    // Événements ERC-20 obligatoires
    // -------------------------------------------------------------------------

    /// @notice Émis à chaque transfert (y compris mint depuis 0x0 et burn vers 0x0)
    event Transfer(address indexed from, address indexed to, uint256 value);

    /// @notice Émis à chaque approbation de dépense par un tiers
    event Approval(address indexed tokenOwner, address indexed spender, uint256 value);

    /// @notice Émis lors du transfert de propriété du contrat
    event OwnershipTransferred(address indexed previousOwner, address indexed newOwner);

    // -------------------------------------------------------------------------
    // Modificateur de contrôle d'accès
    // -------------------------------------------------------------------------

    /**
     * @dev Bloque l'exécution si l'appelant n'est pas le owner.
     *      Appliqué sur mint() et transferOwnership().
     */
    modifier onlyOwner() {
        require(msg.sender == owner, "DoToken42: caller is not the owner");
        _;
    }

    // -------------------------------------------------------------------------
    // Constructeur
    // -------------------------------------------------------------------------

    /**
     * @notice Déploie le contrat, définit le owner et crée l'offre initiale.
     * @dev    Tous les tokens initiaux sont attribués au déployeur.
     *         Transfer depuis address(0) = convention mint ERC-20.
     * @param initialSupply Nombre de tokens à créer (ex: 1000000 pour 1 million)
     */
    constructor(uint256 initialSupply) {
        owner = msg.sender;
        uint256 supply = initialSupply * 10 ** uint256(decimals);
        totalSupply = supply;
        _balances[msg.sender] = supply;
        emit Transfer(address(0), msg.sender, supply);
    }

    // -------------------------------------------------------------------------
    // Fonctions de lecture — standard ERC-20
    // -------------------------------------------------------------------------

    /// @notice Retourne le solde de tokens d'une adresse
    function balanceOf(address account) public view returns (uint256) {
        return _balances[account];
    }

    /// @notice Retourne le montant que spender peut dépenser pour tokenOwner
    function allowance(address tokenOwner, address spender) public view returns (uint256) {
        return _allowances[tokenOwner][spender];
    }

    // -------------------------------------------------------------------------
    // Fonctions d'écriture — standard ERC-20
    // -------------------------------------------------------------------------

    /**
     * @notice Transfère des tokens de l'appelant vers `to`.
     * @param to     Adresse destinataire (ne peut pas être 0x0)
     * @param amount Montant en unités avec décimales
     */
    function transfer(address to, uint256 amount) public returns (bool) {
        require(to != address(0), "DoToken42: transfer to the zero address");
        require(_balances[msg.sender] >= amount, "DoToken42: insufficient balance");
        _balances[msg.sender] -= amount;
        _balances[to] += amount;
        emit Transfer(msg.sender, to, amount);
        return true;
    }

    /**
     * @notice Autorise `spender` à dépenser jusqu'à `amount` tokens au nom de l'appelant.
     * @param spender Adresse autorisée à dépenser
     * @param amount  Montant maximum autorisé (0 pour révoquer)
     */
    function approve(address spender, uint256 amount) public returns (bool) {
        require(spender != address(0), "DoToken42: approve to the zero address");
        _allowances[msg.sender][spender] = amount;
        emit Approval(msg.sender, spender, amount);
        return true;
    }

    /**
     * @notice Transfère des tokens depuis `from` vers `to` via une allowance.
     * @param from   Adresse source (doit avoir approuvé l'appelant)
     * @param to     Adresse destinataire
     * @param amount Montant à transférer
     */
    function transferFrom(address from, address to, uint256 amount) public returns (bool) {
        require(to != address(0), "DoToken42: transfer to the zero address");
        require(_balances[from] >= amount, "DoToken42: insufficient balance");
        require(_allowances[from][msg.sender] >= amount, "DoToken42: allowance exceeded");
        _allowances[from][msg.sender] -= amount;
        _balances[from] -= amount;
        _balances[to] += amount;
        emit Transfer(from, to, amount);
        return true;
    }

    // -------------------------------------------------------------------------
    // Fonctions supplémentaires
    // -------------------------------------------------------------------------

    /**
     * @notice Crée de nouveaux tokens et les attribue à `to`.
     * @dev    Réservé au owner (onlyOwner). Augmente totalSupply.
     * @param to     Adresse qui reçoit les nouveaux tokens
     * @param amount Montant à créer en unités avec décimales
     */
    function mint(address to, uint256 amount) public onlyOwner {
        require(to != address(0), "DoToken42: mint to the zero address");
        totalSupply += amount;
        _balances[to] += amount;
        emit Transfer(address(0), to, amount);
    }

    /**
     * @notice Détruit des tokens de l'appelant, réduit totalSupply.
     * @dev    Accessible à tous — chacun peut brûler ses propres tokens.
     * @param amount Montant à brûler en unités avec décimales
     */
    function burn(uint256 amount) public {
        require(_balances[msg.sender] >= amount, "DoToken42: insufficient balance to burn");
        _balances[msg.sender] -= amount;
        totalSupply -= amount;
        emit Transfer(msg.sender, address(0), amount);
    }

    /**
     * @notice Transfère la propriété du contrat à une nouvelle adresse.
     * @dev    Réservé au owner actuel. Attention : irréversible si mal utilisé.
     * @param newOwner Nouvelle adresse propriétaire
     */
    function transferOwnership(address newOwner) public onlyOwner {
        require(newOwner != address(0), "DoToken42: new owner is the zero address");
        emit OwnershipTransferred(owner, newOwner);
        owner = newOwner;
    }
}
