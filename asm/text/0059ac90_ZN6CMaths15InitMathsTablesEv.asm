.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CMaths11ms_SinTableE:byte
extern unk_859bbc:byte
public _ZN6CMaths15InitMathsTablesEv
public loc_59aca0
.text segment byte public use32 'CODE'
_ZN6CMaths15InitMathsTablesEv:
push ecx
xor eax, eax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
jmp short loc_59aca0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_59aca0:
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
inc eax
cmp eax, 0100h
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
fmul dword ptr ds:[unk_859bbc]
fsin
fstp dword ptr [eax*4 + _ZN6CMaths11ms_SinTableE]
jl short loc_59aca0
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
