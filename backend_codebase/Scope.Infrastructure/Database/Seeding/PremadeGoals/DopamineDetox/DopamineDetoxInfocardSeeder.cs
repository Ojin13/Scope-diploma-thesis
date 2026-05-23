using Microsoft.EntityFrameworkCore;
using Scope.Infrastructure.Entities.Goals;

namespace Scope.Infrastructure.Database.Seeding.PremadeGoals.DopamineDetox;

public static class DopamineDetoxInfocardSeeder
{
    private static readonly DateTime Ts = DateTime.UnixEpoch;

    public static void SeedDopamineDetoxInfocards(this ModelBuilder modelBuilder)
    {
        modelBuilder
            .Entity<PremadeInfocardEntity>()
            .HasData(
                // ════════════════════════════════════════════════════
                // WEEK 1 INFOCARDS
                // ════════════════════════════════════════════════════
                new PremadeInfocardEntity
                {
                    Id = DopamineDetoxIds.IcW1Addiction,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "How your brain became addicted to stimulation",
                    Content =
                        "Your brain runs a reward prediction system built for a world where pleasure was scarce and hard-earned. Food required hunting. Social bonding required physical presence. Entertainment required effort. That system now operates in a world where a single device in your pocket delivers unlimited food delivery, social validation, entertainment, pornography, gambling, shopping, and novelty - all with zero effort and zero delay.\n\n"
                        + "Neuroscientist Dr. Anna Lembke at Stanford describes what happens next through the pleasure-pain balance. Every spike of dopamine from a notification, a like, or a new video triggers an equal and opposite dip below your baseline. Your brain compensates for the spike by reducing dopamine receptor sensitivity. Over time, you need more stimulation to feel the same reward, and the absence of stimulation feels actively painful. That restless, anxious feeling when you have nothing to do is not boredom. It is mild withdrawal.\n\n"
                        + "The good news is that this process is reversible. Lembke\u2019s clinical research shows that approximately 30 days of reduced stimulation allows the brain\u2019s reward system to recalibrate. Activities that felt boring - reading, walking, sitting quietly, having a conversation - start to register as genuinely pleasurable again. That is exactly what this month is designed to do.",
                    PremadeGoalId = DopamineDetoxIds.W1,
                    SortOrder = 0,
                },
                new PremadeInfocardEntity
                {
                    Id = DopamineDetoxIds.IcW1D2Triggers,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "The three types of triggers that hijack your attention",
                    Content =
                        "Behavioral researchers have identified three categories of triggers that drive compulsive technology use. The first is environmental - your phone is visible, a notification sound plays, you walk past your computer. These triggers exploit the brain\u2019s orientation response, an automatic attention shift toward novel stimuli that evolved to detect predators but now fires at every buzz and ping.\n\n"
                        + "The second is emotional. Boredom, anxiety, loneliness, frustration, and even mild discomfort send you reaching for stimulation. This is not weakness. It is classical conditioning - your brain has learned that the phone reliably removes unpleasant feelings within seconds, making it the default coping mechanism for any negative state.\n\n"
                        + "The third is temporal - habitual moments. Waking up, waiting in line, sitting on the toilet, lying in bed before sleep. These are gaps in your day where the phone fills the vacuum automatically because it always has. Once you can label which type of trigger is firing in real time, you gain a few seconds of choice between the trigger and the response. Those seconds are where the entire detox happens.",
                    PremadeGoalId = DopamineDetoxIds.W1D2,
                    SortOrder = 0,
                },
                new PremadeInfocardEntity
                {
                    Id = DopamineDetoxIds.IcW1D4Replacement,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Why willpower fails and environment design works",
                    Content =
                        "The dominant narrative around behavior change is that you need more discipline. Decades of research in behavioral psychology say the opposite. Willpower is a finite resource that depletes throughout the day. By evening, when most people do their heaviest phone scrolling, willpower is at its lowest. Relying on it is setting yourself up to fail.\n\n"
                        + "What works instead is environment design. Behavioral economist Richard Thaler won a Nobel Prize for research showing that the easiest option wins almost every time. If your phone is the easiest source of stimulation, you will use it. If a book is sitting on your couch and your phone is in another room, you will read the book. This is not about being weak or strong. It is about physics - behavior follows the path of least resistance.\n\n"
                        + "Today you build your replacement list. A menu of screen-free activities you can reach for when the urge to scroll hits. The key is making these alternatives physically easier to access than your phone. Place the book on the couch. Put the guitar by your chair. Leave the running shoes by the door. Make the right choice the lazy choice.",
                    PremadeGoalId = DopamineDetoxIds.W1D4,
                    SortOrder = 0,
                },
                // ════════════════════════════════════════════════════
                // WEEK 2 INFOCARDS
                // ════════════════════════════════════════════════════
                new PremadeInfocardEntity
                {
                    Id = DopamineDetoxIds.IcW2Boredom,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Why boredom is the most underrated skill you can build",
                    Content =
                        "Boredom has a reputation problem. It feels like a failure state - something went wrong, you should be doing something, this is a waste of time. But neuroscience tells a different story. When your brain has nothing external to process, it activates the default mode network - the same neural circuitry responsible for creativity, self-reflection, future planning, and empathy. Every major creative breakthrough in history happened not during stimulation but during the idle time afterward.\n\n"
                        + "The problem is that most people never reach that state anymore. The average gap between one stimulation and the next - checking your phone in line, scrolling during a commercial, listening to a podcast while walking - is measured in seconds. Your default mode network never gets the runway it needs to activate. You are essentially running your brain\u2019s most valuable system at zero capacity because you refuse to let it boot up.\n\n"
                        + "Boredom tolerance is a skill. Like any skill, it improves with practice and atrophies with neglect. This week you train it deliberately. The restlessness you feel during the quiet blocks is not a sign that something is wrong. It is the sensation of a muscle that has not been used in years being asked to work. It gets easier. It also gets valuable in ways that will surprise you.",
                    PremadeGoalId = DopamineDetoxIds.W2,
                    SortOrder = 0,
                },
                new PremadeInfocardEntity
                {
                    Id = DopamineDetoxIds.IcW2D2DefaultMode,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "What your brain does when you finally let it rest",
                    Content =
                        "In 2001, neuroscientist Marcus Raichle discovered something unexpected. When subjects in brain scanners were told to do nothing - just rest with their eyes closed - their brains did not go quiet. A specific network of regions lit up, consistently and reliably, every time the brain was freed from external tasks. He called it the default mode network.\n\n"
                        + "This network is responsible for autobiographical memory, imagining the future, understanding other people\u2019s perspectives, creative problem-solving, and moral reasoning. It is arguably the most distinctly human part of your brain. And it only activates when you are not focused on anything external. Every time you fill a gap with your phone, you shut it down.\n\n"
                        + "Research by Mary Helen Immordino-Yang at USC showed that the default mode network is essential for what she calls constructive internal reflection - the process by which your brain makes meaning from your experiences. Without it, you accumulate experiences but never integrate them. You know facts but lack wisdom. You consume content but produce no insight. Today you give your default mode network a real workout.",
                    PremadeGoalId = DopamineDetoxIds.W2D2,
                    SortOrder = 0,
                },
                new PremadeInfocardEntity
                {
                    Id = DopamineDetoxIds.IcW2D4AttentionSpan,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Your attention span is not broken - it was stolen",
                    Content =
                        "A widely cited Microsoft study claimed that the human attention span dropped to 8 seconds - less than a goldfish. That study has been thoroughly debunked. Human attention capacity has not changed. What changed is the environment. The number of stimuli competing for your attention at any given moment has increased exponentially.\n\n"
                        + "Gloria Mark at UC Irvine tracked knowledge workers and found that the average time spent on a single screen before switching dropped from 150 seconds in 2004 to 47 seconds in 2020. Not because brains deteriorated, but because the number of interruption sources multiplied. Email, Slack, social media, news alerts, app notifications - each one fragments attention further.\n\n"
                        + "The encouraging finding is how quickly attention recovers when the interruptions stop. Mark\u2019s research also showed that workers who took a five-day break from email reported significantly lower stress and higher focus. You are now almost two weeks into reducing your interruption load. Today you test whether your sustained attention has already started to bounce back.",
                    PremadeGoalId = DopamineDetoxIds.W2D4,
                    SortOrder = 0,
                },
                // ════════════════════════════════════════════════════
                // WEEK 3 INFOCARDS
                // ════════════════════════════════════════════════════
                new PremadeInfocardEntity
                {
                    Id = DopamineDetoxIds.IcW3Reset,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name =
                        "What happens in your brain after two weeks without constant stimulation",
                    Content =
                        "By now your dopamine receptors have been recalibrating for two weeks. The neuroscience of what is happening is well documented. When you reduce the frequency and intensity of dopamine spikes, your brain upregulates D2 receptors - it literally grows more docking stations for dopamine. This means the same amount of dopamine now produces a stronger signal. Activities that felt flat or boring two weeks ago start to register as genuinely satisfying.\n\n"
                        + "Dr. Lembke describes patients who, after 30 days of reduced stimulation, report that food tastes better, conversations feel richer, nature looks more vivid, and they can concentrate for longer without effort. These are not subjective impressions - they reflect measurable changes in receptor density and baseline dopamine levels.\n\n"
                        + "You are in the critical window right now. Weeks three and four are where the reset completes. The discomfort you felt in Week 1 and the boredom you trained in Week 2 were preparation for this. If you push through this week, you will come out the other side with a brain that is genuinely more sensitive to ordinary experience. That is not willpower. That is neuroplasticity.",
                    PremadeGoalId = DopamineDetoxIds.W3,
                    SortOrder = 0,
                },
                new PremadeInfocardEntity
                {
                    Id = DopamineDetoxIds.IcW3D2Flow,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Flow states require a quiet brain - here is why",
                    Content =
                        "Psychologist Mihaly Csikszentmihalyi spent decades studying flow - the state of complete absorption where time disappears, performance peaks, and the experience itself becomes its own reward. He found that flow requires a specific set of conditions. The task must be challenging enough to demand full attention but not so hard that it causes anxiety. And critically, there can be no interruptions.\n\n"
                        + "A single interruption does not just cost you the seconds it takes to handle it. Gloria Mark\u2019s research at UC Irvine found that it takes an average of 23 minutes and 15 seconds to fully return to the original task after an interruption. That means a 2-hour work block with 3 interruptions contains zero periods of deep focus. You were never fully engaged because you were always recovering.\n\n"
                        + "What you have been building over the past two weeks - reduced notifications, phone-free mornings, extended screen-free blocks - is the infrastructure that makes flow possible. Today you test whether your newly quiet brain can sustain the kind of focus that produces genuinely exceptional work.",
                    PremadeGoalId = DopamineDetoxIds.W3D2,
                    SortOrder = 0,
                },
                new PremadeInfocardEntity
                {
                    Id = DopamineDetoxIds.IcW3D4Nature,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Why nature resets your brain faster than anything else",
                    Content =
                        "Psychologists Stephen and Rachel Kaplan developed Attention Restoration Theory after decades of studying how environments affect cognitive function. Their core finding is that natural environments restore directed attention - the effortful focus you use for work and decision-making - through a mechanism they call soft fascination.\n\n"
                        + "Natural stimuli like moving water, rustling leaves, birdsong, and changing light engage your attention gently, without demanding effort. This allows the neural circuits responsible for directed attention to rest and recover. Urban environments do the opposite - traffic, signs, crowds, and screens demand constant effortful processing.\n\n"
                        + "A study in Psychological Science found that a 50-minute walk in nature improved working memory and attention by 20 percent compared to the same walk in an urban setting. The effect is dose-dependent - more time in nature produces more restoration. Today you combine the detox\u2019s reduced stimulation with nature\u2019s restorative properties to give your attention system the deepest recovery possible.",
                    PremadeGoalId = DopamineDetoxIds.W3D4,
                    SortOrder = 0,
                },
                // ════════════════════════════════════════════════════
                // WEEK 4 INFOCARDS
                // ════════════════════════════════════════════════════
                new PremadeInfocardEntity
                {
                    Id = DopamineDetoxIds.IcW4Reintroduction,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "How to reintroduce technology without losing what you built",
                    Content =
                        "Cal Newport\u2019s digital declutter protocol ends with what he calls the curation phase. After 30 days of reduced technology, you do not go back to your old setup. You start fresh and selectively reintroduce only the tools and platforms that pass a strict test. Does this technology directly support something I deeply value? Is it the best way to serve that value? Can I constrain how and when I use it?\n\n"
                        + "If a technology does not pass all three questions, it does not come back. This sounds extreme, but after 30 days without it, you already know the answer. You have already lived without it and discovered whether you actually missed it or just reflexively reached for it.\n\n"
                        + "The danger in this final week is regression. Your brain remembers the old pathways. The first time you open a social media app after three weeks, the dopamine response will feel stronger than before because your receptors are freshly sensitized. This is why controlled, rule-bound reintroduction matters. You are not banning technology. You are becoming its architect instead of its victim.",
                    PremadeGoalId = DopamineDetoxIds.W4,
                    SortOrder = 0,
                },
                new PremadeInfocardEntity
                {
                    Id = DopamineDetoxIds.IcW4D2Sensitized,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "Your brain is sensitized now - here is what that means",
                    Content =
                        "After three weeks of reduced stimulation, your dopamine receptors have upregulated. You are more sensitive to reward signals than you were at the start. This is the whole point of the detox - but it also creates a vulnerability. The first high-dopamine stimulus you encounter will hit harder than it used to.\n\n"
                        + "This is why controlled reintroduction matters. If you reinstall everything at once and spend an evening binge-scrolling, you will undo a significant portion of the recalibration in a single session. The pleasure-pain balance tips fast in both directions.\n\n"
                        + "The strategy is to reintroduce one thing at a time, with clear rules about when and how you use it, and to observe how it affects your mood, focus, and urges over the next 24 hours. If a platform or app triggers the old compulsive patterns - mindless scrolling, losing track of time, feeling worse after using it - that is information. It means your brain still has a conditioned response to that specific stimulus, and it may need to stay off your phone permanently or be constrained to a desktop browser where access requires more effort.",
                    PremadeGoalId = DopamineDetoxIds.W4D2,
                    SortOrder = 0,
                },
                new PremadeInfocardEntity
                {
                    Id = DopamineDetoxIds.IcW4D5SocialMedia,
                    CreatedAt = Ts,
                    UpdatedAt = Ts,
                    IsDeleted = false,
                    Name = "What the research actually says about social media and well-being",
                    Content =
                        "A 2018 University of Pennsylvania study had participants limit social media to 30 minutes per day for three weeks. The result was significant decreases in loneliness and depression, with the biggest improvements in people who started with the highest depression scores. A study on dopamine fasting from Facebook specifically found that a one-week break helped students reclaim 13.3 hours and reduced depressive symptoms by 17 percent.\n\n"
                        + "But the picture is more nuanced than social media is bad. Research consistently shows that passive consumption - scrolling through feeds, watching others\u2019 highlight reels - is associated with worse mental health. Active engagement - messaging friends, posting meaningful content, coordinating real-world meetups - is associated with neutral or positive outcomes.\n\n"
                        + "The question is not whether to use social media. It is whether you can use it in a way that is exclusively active and intentional, with zero passive scrolling. For most people, the honest answer is no - the platforms are designed to pull you from active use into passive consumption. If that is true for you, the healthiest choice may be to keep social media off your phone entirely and access it only through a desktop browser with time limits.",
                    PremadeGoalId = DopamineDetoxIds.W4D5,
                    SortOrder = 0,
                }
            );
    }
}
