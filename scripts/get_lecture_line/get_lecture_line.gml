function get_lecture_line(lecture, stage) {
    // Lectures:
    // 0 = Italian Language and Culture
    // 1 = Political Theory
    // 2 = British Literature
    // 3 = Rhetoric and Debate

    var lines = array_create(0);

    if (lecture == 0) {
        // Italian Language and Culture
        lines = [
            "Good morning everyone, and welcome back. Today we continue our exploration of Italian culture.",
            "Italy is not merely a language - it is a way of life. From the rolling hills of Tuscany to the canals of Venice, every region tells its own story.",
            "Let's look at some key phrases. 'La dolce vita' - the sweet life. 'Che bella giornata!' - what a beautiful day!",
            "...",
            "And that brings us to our assignment for today. I'd like you to write a short reflection - in English is fine - on what aspect of Italian culture resonates most with you.",
            "You may work wherever you feel most inspired. Class dismissed!"
        ];
    } else if (lecture == 1) {
        // Political Theory
        lines = [
            "Good morning. Today we're diving into the social contract - one of the most foundational concepts in political philosophy.",
            "Rousseau argued that legitimate political authority comes only from a covenant between free individuals. But is that covenant truly free?",
            "Hobbes, on the other hand, believed without authority, life would be - and I quote - 'solitary, poor, nasty, brutish, and short.'",
            "...",
            "For your assignment, I'd like a short paragraph on which theorist you find more convincing - Rousseau or Hobbes - and why.",
            "Take your time with it. You're dismissed!"
        ];
    } else if (lecture == 2) {
        // British Literature
        lines = [
            "Morning, everyone. Today we're looking at the Romantic period - a time of passion, nature, and rebellion against reason.",
            "Keats wrote 'A thing of beauty is a joy forever.' The Romantics believed art and emotion were the highest forms of truth.",
            "Wordsworth found the divine in nature itself. For him, a walk through the countryside was as meaningful as any church service.",
            "...",
            "Your assignment: find a short poem from the Romantic period that speaks to you and write two sentences on why. Simple as that.",
            "Off you go - find somewhere quiet to work on it!"
        ];
    } else {
        // Rhetoric and Debate
        lines = [
            "Good morning. Rhetoric - the art of persuasion - is perhaps the most practical skill you will ever learn.",
            "Aristotle identified three modes of persuasion: ethos, pathos, and logos. Credibility, emotion, and logic.",
            "A great argument doesn't just present facts - it understands its audience. Today we'll look at how to structure a compelling case.",
            "...",
            "For today's assignment, pick any opinion you hold and write three sentences defending it - one using ethos, one pathos, one logos.",
            "Class dismissed. Go find a good spot to think it through!"
        ];
    }

    if (stage < array_length(lines)) {
        return lines[stage];
    } else {
        return ""; // signals end of dialogue
    }
}