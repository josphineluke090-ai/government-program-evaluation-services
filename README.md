# Government Program Evaluation Services

This project implements a Clarity smart contract for comprehensive government program evaluation and impact assessment. The contract enables evaluators to register programs, track outcomes, measure cost-effectiveness, and provide improvement recommendations.

## Key Features

- **Program Registration**: Create and track government programs with budgets and participant metrics
- **Outcome Measurement**: Record program outcomes against target metrics to assess effectiveness
- **Impact Analysis**: Calculate and update impact ratings based on evaluation data
- **Cost-Effectiveness Evaluation**: Analyze cost per outcome and efficiency metrics
- **Improvement Recommendations**: Track and manage prioritized improvement actions for programs

## Technical Implementation

The smart contract uses Clarity maps to efficiently store program records, evaluation data, and improvement actions. It implements proper access controls for admin functions and includes validation checks for data integrity. The contract leverages Clarity's robust type system to prevent common security vulnerabilities.

## Getting Started

```bash
clarinet check     # Validate the contract
npm test           # Run the test suite
```

## Contract Functions

- `register-program`: Initialize a new government program
- `submit-evaluation`: Submit evaluation results with effectiveness scores
- `update-impact-rating`: Update program impact ratings and outcome scores
- `record-improvement-action`: Log recommended improvements with priority levels
- `get-program`: Retrieve program details
- `get-evaluation`: Access evaluation records

