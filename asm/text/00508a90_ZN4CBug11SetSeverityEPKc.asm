.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CBug8SetFieldEiPvj:near
public _ZN4CBug11SetSeverityEPKc
public loc_508aa0
.text segment byte public use32 'CODE'
_ZN4CBug11SetSeverityEPKc:
push esi
mov esi, dword ptr [esp + 8]
mov eax, esi
push edi
lea edi, [eax + 1]
jmp short loc_508aa0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_508aa0:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_508aa0
sub eax, edi
push eax
push esi
push 6
call near ptr _ZN4CBug8SetFieldEiPvj
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
