.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7854e4
public loc_7854f3
public loc_7854fb
.text segment byte public use32 'CODE'
sub_7854e4:
mov eax, dword ptr [esp + 4]
test eax, eax
jne short loc_7854f3
mov eax, 080004005h
jmp short loc_7854fb
loc_7854f3:
mov eax, dword ptr [eax + 034h]
mov dword ptr [ecx + 034h], eax
xor eax, eax
loc_7854fb:
ret 4
.text ends
end
