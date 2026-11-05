.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CClouds13CloudRotationE:byte
extern _ZN8CWeather4WindE:byte
extern __ftol2:near
extern unk_858b34:byte
extern unk_858b8c:byte
extern unk_858c24:byte
extern unk_858c54:byte
extern unk_858cdc:byte
extern unk_862e1c:byte
extern unk_b6f178:byte
extern unk_c6aa6c:byte
public _ZN7CClouds6UpdateEv
public loc_71304a
.text segment byte public use32 'CODE'
_ZN7CClouds6UpdateEv:
push ecx
fld dword ptr ds:[unk_b6f178]
mov eax, dword ptr ds:[unk_c6aa6c]
test eax, eax
fsub dword ptr ds:[unk_862e1c]
fsin
fmul dword ptr ds:[_ZN8CWeather4WindE]
fmul dword ptr ds:[unk_858cdc]
fadd dword ptr ds:[_ZN7CClouds13CloudRotationE]
fstp dword ptr ds:[_ZN7CClouds13CloudRotationE]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[_ZN8CWeather4WindE]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr ds:[unk_858c24]
fmul dword ptr ds:[unk_858b34]
fild dword ptr ds:[unk_c6aa6c]
jge short loc_71304a
fadd dword ptr ds:[unk_858c54]
loc_71304a:
faddp st(1), st(0)
call near ptr __ftol2
mov dword ptr ds:[unk_c6aa6c], eax
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
