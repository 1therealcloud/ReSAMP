.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN9CDecision10SetDefaultEv
public loc_600540
.text segment byte public use32 'CODE'
_ZN9CDecision10SetDefaultEv:
xor eax, eax
lea edx, [ecx + 030h]
push esi
jmp short loc_600540
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_600540:
mov dword ptr [ecx + eax*4], 0FFFFFFFFh
lea esi, [ecx + eax*4 + 018h]
mov dword ptr [esi], 0
mov word ptr [edx], 0
inc eax
add edx, 2
cmp eax, 6
jl short loc_600540
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
