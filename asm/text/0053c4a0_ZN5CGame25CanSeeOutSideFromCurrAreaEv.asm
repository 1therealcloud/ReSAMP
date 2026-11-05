.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CGame8currAreaE:byte
public _ZN5CGame25CanSeeOutSideFromCurrAreaEv
.text segment byte public use32 'CODE'
_ZN5CGame25CanSeeOutSideFromCurrAreaEv:
mov ecx, dword ptr ds:[_ZN5CGame8currAreaE]
xor eax, eax
test ecx, ecx
sete al
ret
db 090h,090h
.text ends
end
