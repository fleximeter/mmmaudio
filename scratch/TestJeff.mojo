from mmm_audio import *

struct TestJeff(Movable, Copyable):
    var world: World
    var messenger: Messenger
    var frequency: Float64
    var synth: Osc[2, interp=Interp.linear]
    var env: ADSREnv
    var gate: Bool
    var amp: Float64
    
    def __init__(out self, world: World):
        self.world = world
        self.messenger = Messenger(self.world)
        self.synth = Osc[2, interp=Interp.linear](self.world)
        self.env = ADSREnv(self.world)
        self.frequency = 440.0
        self.amp = 0.2
        self.gate = True

    @always_inline
    def next(mut self) -> MFloat[2] :
        _ = self.messenger.notify_update("freq", self.frequency)
        _ = self.messenger.notify_update("amp", self.amp)
        _ = self.messenger.notify_update("gate", self.gate)
        var out = self.synth.next(self.frequency)
        out = out * self.env.next[interp=Interp.linear](1e-3, 1e-1, 0.3, 0.5, self.gate)
        return out * self.amp