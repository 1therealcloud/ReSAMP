.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern g_blendDist_:byte
extern timerDef:byte
extern unk_858c54:byte
public _ZN6CTimer17GetCyclesPerFrameEv
public loc_561a66
.text segment byte public use32 'CODE'
_ZN6CTimer17GetCyclesPerFrameEv:
push ecx
mov eax, dword ptr ds:[timerDef]
fild dword ptr ds:[timerDef]
test eax, eax
jge short loc_561a66
fadd dword ptr ds:[unk_858c54]
loc_561a66:
fmul dword ptr ds:[g_blendDist_]
add esp, 4
jmp near ptr __ftol2
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
