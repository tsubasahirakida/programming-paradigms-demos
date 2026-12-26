type Employee = { id: number; name: string; managerId: number | null };

const employees: Employee[] = [
  { id: 1, name: "ito", managerId: null },
  { id: 2, name: "suzuki", managerId: 1 },
  { id: 3, name: "tanaka", managerId: 1 },
  { id: 4, name: "sato", managerId: 2 },
  { id: 5, name: "takahashi", managerId: 2 },
  { id: 6, name: "watanabe", managerId: 4 },
];

function approvalRoute(name: string): string[] {
  const route: string[] = [];
  let current = employees.find((e) => e.name === name);
  while (current !== undefined && current.managerId !== null) {
    const managerId = current.managerId;
    current = employees.find((e) => e.id === managerId);
    if (current !== undefined) {
      route.push(current.name);
    }
  }
  return route;
}

console.log(approvalRoute("watanabe"));
