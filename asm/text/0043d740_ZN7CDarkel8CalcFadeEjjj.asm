.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CDarkel8CalcFadeEjjj
public loc_43d775
public loc_43d794
public loc_43d797
.text segment byte public use32 'CODE'
_ZN7CDarkel8CalcFadeEjjj:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [esp + 8]
cmp ecx, eax
jb short loc_43d797
mov edx, dword ptr [esp + 0Ch]
cmp ecx, edx
ja short loc_43d797
push esi
lea esi, [eax + 01F4h]
cmp ecx, esi
pop esi
jae short loc_43d775
sub ecx, eax
imul ecx, ecx, 0FFh
mov eax, 010624DD3h
mul ecx
mov eax, edx
shr eax, 5
ret
loc_43d775:
lea eax, [edx - 01F4h]
cmp ecx, eax
jbe short loc_43d794
sub edx, ecx
imul edx, edx, 0FFh
mov eax, 010624DD3h
mul edx
mov eax, edx
shr eax, 5
ret
loc_43d794:
or al, 0FFh
ret
loc_43d797:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
