.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern __ftol2:near
extern _floor:near
extern _twoPi:byte
extern fZero:byte
extern unk_859000:byte
extern unk_8594f0:byte
extern unk_859f50:byte
public _ZN8CGeneral24GetNodeHeadingFromVectorEff
public loc_53cde9
public loc_53ce08
.text segment byte public use32 'CODE'
_ZN8CGeneral24GetNodeHeadingFromVectorEff:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
push 0
push 0
push eax
push ecx
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fcom dword ptr ds:[fZero]
add esp, 010h
fnstsw ax
test ah, 5
jp short loc_53cde9
fadd dword ptr ds:[_twoPi]
loc_53cde9:
fsubr dword ptr ds:[_twoPi]
fadd dword ptr ds:[unk_859f50]
fcom dword ptr ds:[_twoPi]
fnstsw ax
test ah, 1
jne short loc_53ce08
fsub dword ptr ds:[_twoPi]
loc_53ce08:
fmul dword ptr ds:[unk_8594f0]
sub esp, 8
fmul dword ptr ds:[unk_859000]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
jmp near ptr __ftol2
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
