.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _currentJumptableVar:byte
extern _jumptableLabelCount:byte
extern _jumptableSize:byte
extern defaultJump:byte
extern defaultJumpFlag:byte
public _ZN11CTheScripts31ReinitialiseSwitchStatementDataEv
.text segment byte public use32 'CODE'
_ZN11CTheScripts31ReinitialiseSwitchStatementDataEv:
xor eax, eax
mov word ptr ds:[_jumptableSize], ax
mov dword ptr ds:[_currentJumptableVar], eax
mov byte ptr ds:[defaultJumpFlag], al
mov dword ptr ds:[defaultJump], eax
mov word ptr ds:[_jumptableLabelCount], ax
ret
db 090h,090h
.text ends
end
