// 1. CONFIGURATION
const validationRules = {
    username: { required: true, minLength: 5, checkUnique: true },
    address: {
        city: { required: true },
        zip: { required: true, isNumeric: true }
    }
};

//additonal field to test the dynamic rules
validationRules.email = { required: true };

//simple backend to check if the entry is already used
async function simpleBackend(name) {
    const takenNames = ['admin', 'junior', 'coder'];
    return new Promise(resolve => {
        setTimeout(() => resolve(!takenNames.includes(name.toLowerCase())), 1000);
    });
}

//core validation
async function validate(data, rules) {
    let errors = {};

    for (let key in rules) {
        const rule = rules[key];
        const value = data[key];

        //if field is empty: required
        if (rule.required && (!value || value.trim() === "")) {
            errors[key] = "Required.";
            continue;
        }

        //nested validation
        if (typeof rule === 'object' && !rule.required && !rule.minLength) {
            const nestedErrors = await validate(value, rule);
            if (Object.keys(nestedErrors).length > 0) errors[key] = nestedErrors;
        }

        //set minimum characters
        if (rule.minLength && value.length < rule.minLength) {
            errors[key] = `Minimum of ${rule.minLength} characters.`;
        }

        //if username is already taken
        if (rule.checkUnique && value) {
            const isUnique = await simpleBackend(value);
            if (!isUnique) errors[key] = "The username is already taken";
        }

       //numbers only
        if (rule.isNumeric && value && isNaN(value)) {
            errors[key] = "Numbers only.";
        }
    }

    return errors;
}

// front end
async function handleRegister() {
    const formData = {
        username: document.getElementById('username').value,
        email: document.getElementById('email').value,
        address: {
            city: document.getElementById('address-city').value,
            zip: document.getElementById('address-zip').value
        }
    };

    // Clear error message display
    document.querySelectorAll('.error-message').forEach(el => el.style.display = 'none');

    const errors = await validate(formData, validationRules);

    if (Object.keys(errors).length > 0) {
        displayErrors(errors);
    } else {
        alert("Success!");
    }
}

function displayErrors(errors, prefix = "") {
    for (let key in errors) {
        const errorVal = errors[key];
        const fieldId = prefix ? `error-${prefix}-${key}` : `error-${key}`;

        if (typeof errorVal === 'string') {
            const errorDiv = document.getElementById(fieldId);
            if (errorDiv) {
                errorDiv.innerText = errorVal;
                errorDiv.style.display = 'block';
            }
        } else {
            displayErrors(errorVal, key);
        }
    }
}