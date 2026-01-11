import './style.css'
// @ts-ignore
import { Elm } from "./elm/Main.elm"

interface ElmApp {
  ports: {
    gotPages: {
      send: CallableFunction
    },
    requestPages: {
      subscribe: CallableFunction,
      unsubscribe: CallableFunction
    }
  }
}

const elmApp: ElmApp = Elm.Main.init({
  node: document.getElementById('elm-container'),
  flags: {
    pages: [
      {
        content: "# Advantages of using Functional Programming"
      },
      {
        content: `## Pure Functions
  One of the key advantages of functional programming is its ability to **increase reliability** in software development. Pure functions, which are functions that have **no side effects** and always return the same output for a given input, make it easier to reason about code and 
predict its behavior. This can help developers avoid bugs and errors that can arise from complex state management in imperative programming.

Pure functions have several properties that make them more reliable than impure functions. First, they are deterministic, meaning that they will always return the same output for a given input. This eliminates the possibility of non-deterministic behavior, which can be a 
major source of bugs and errors in imperative code.

Second, pure functions are thread-safe, meaning that they can be safely called from multiple threads without the need for locks or other synchronization mechanisms. This can simplify concurrent programming and make it easier to write code that can take advantage of multi-core 
processors.
`
      },
      {
        content: `
  Third, pure functions are **composable**, meaning that they can be easily combined with other pure functions to create more complex behaviors. This allows developers to build large, complex systems from small, simple parts, which can improve code readability and maintainability.
Another advantage of functional programming is its ability to improve code readability and maintainability. The use of immutable data and higher-order functions can make code more concise and easier to understand. Immutable data, in particular, can help avoid the confusion 
that can arise from mutable state in imperative code.

Higher-order functions, such as map, filter, and reduce, can also make code more concise and expressive. These functions allow developers to perform common operations on collections of data in a declarative way, without the need for explicit loops or conditional statements. 
This can lead to code that is easier to read and understand, as well as code that is less prone to bugs and errors.`
      },
      {
        content: `## Concurrent/Parallel Programming 
  Another benefit of functional programming is its support for concurrent and parallel programming. Pure functions are inherently thread-safe, making it easier to write concurrent programs that can take advantage of multi-core processors. This can lead to improved performance 
and scalability in applications that require high levels of concurrency.

Functional programming languages often provide powerful abstractions for concurrent and parallel programming, such as monads, actors, and software transactional memory. These abstractions make it easier to write correct and efficient concurrent code, without the need for 
low-level synchronization primitives like locks or semaphores.

A fourth advantage of functional programming is its suitability for data processing and transformation tasks. The use of higher-order functions such as map, filter, and reduce can make it easy to manipulate and transform large datasets in a declarative and functional way. 
This can lead to more efficient and performant code, as well as code that is easier to test and debug.
        `
      },
      {
        content: `     
  Functional programming languages often provide powerful libraries and frameworks for data processing and transformation, such as LINQ in F# and C#, and the Pandas library in Python. These tools make it easy to work with large datasets, perform complex transformations, and 
analyze data in a functional way.

A fifth advantage of functional programming is its ability to support generic programming and reusable code. The use of higher-order functions and type classes (in languages like Haskell) can make it easy to write generic code that can be reused across different data types 
and domains. This can lead to a more modular and maintainable codebase, as well as code that is easier to test and debug.

Functional programming also encourages the use of strong typing and type inference, which can help catch errors at compile time and prevent runtime errors. This can lead to more robust and reliable code, as well as code that is easier to understand and maintain.
        `
      },
      {
        content: `## Philosophy & Culture
  In addition to its technical advantages, functional programming also offers several cultural and philosophical benefits. FP encourages a more declarative and functional way of thinking, which can help developers focus on the problem they are trying to solve, rather than the 
implementation details. This can lead to more elegant and expressive code, as well as code that is easier to understand and maintain.

FP also promotes immutability and referential transparency, which can help developers avoid common pitfalls of imperative programming, such as mutable state, side effects, and non-determinism. This can lead to code that is more robust, predictable, and testable, as well as 
code that is easier to reason about and debug.

Another cultural benefit of FP is its emphasis on functional purity and correctness. Functional programming languages often provide powerful type systems and formal methods for verifying the correctness of code, such as dependent types and proof assistants. These tools can 
help developers ensure that their code meets certain correctness criteria, and prevent bugs and errors from creeping into the codebase.
        `
      },

    ]
  }
});

function* mockGenerator() {
  yield [
    {
      content: `## Community     
  Finally, functional programming offers a rich and vibrant community of developers, researchers, and practitioners. FP has a long and storied history, dating back to the early days of computer science, and has a strong following in both academia and industry. This community 
provides a wealth of resources, tools, and knowledge for developers who want to learn and use functional programming in their work.

        `
    },
    {
      content: `# Conclusion
Functional programming offers many advantages over traditional imperative programming paradigms. Its emphasis on pure functions, immutable data, and higher-order functions can lead to **increased reliability**, **improved code readability** and **maintainability**, support 
for concurrent and parallel programming, efficient data processing and transformation, and reusable code. These benefits make FP an attractive choice for developers who want to write high-quality, maintainable, and performant software.
`
    },

  ];
}

const mockApi = mockGenerator();

elmApp.ports.requestPages.subscribe(async (_currentPageIndex: number) => {
  // mock a request
  setTimeout(() => {
    let nextValue = mockApi.next().value;

    if (nextValue) {
      elmApp.ports.gotPages.send(JSON.stringify({ pages: nextValue }));
    }
  }, 500)

});