// Usage: <div class="quiz" data-answer="1"><p>Q</p><button>..</button>...<p class="why">..</p></div>
// data-answer is the zero-based index of the correct button.
document.querySelectorAll('.quiz').forEach(quiz => {
  const buttons = [...quiz.querySelectorAll('button')];
  const answer = Number(quiz.dataset.answer);
  buttons.forEach((button, i) => button.addEventListener('click', () => {
    if (quiz.classList.contains('done')) return;
    if (i === answer) {
      button.classList.add('right');
      quiz.classList.add('done');
    } else {
      button.classList.add('wrong');
    }
  }));
});
