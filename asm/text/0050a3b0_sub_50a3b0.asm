.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_50a3b0
public loc_50a47e
.text segment byte public use32 'CODE'
sub_50a3b0:
push ebx
xor ebx, ebx
mov eax, 03F800000h
or edx, 0FFFFFFFFh
cmp byte ptr [ecx + 0D44h], bl
mov dword ptr [ecx + 0D48h], eax
mov dword ptr [ecx + 0D4Ch], eax
mov dword ptr [ecx + 0D50h], ebx
mov dword ptr [ecx + 0D54h], edx
jne near ptr loc_50a47e
mov dword ptr [ecx + 0CF4h], edx
mov dword ptr [ecx + 0CF8h], eax
mov dword ptr [ecx + 0CFCh], eax
mov dword ptr [ecx + 0D00h], ebx
mov dword ptr [ecx + 0D04h], edx
mov dword ptr [ecx + 0D08h], eax
mov dword ptr [ecx + 0D0Ch], eax
mov dword ptr [ecx + 0D10h], ebx
mov dword ptr [ecx + 0D14h], edx
mov dword ptr [ecx + 0D18h], eax
mov dword ptr [ecx + 0D1Ch], eax
mov dword ptr [ecx + 0D20h], ebx
mov dword ptr [ecx + 0D24h], edx
mov dword ptr [ecx + 0D28h], eax
mov dword ptr [ecx + 0D2Ch], eax
mov dword ptr [ecx + 0D30h], ebx
mov dword ptr [ecx + 0D34h], edx
mov dword ptr [ecx + 0D38h], eax
mov dword ptr [ecx + 0D3Ch], eax
mov dword ptr [ecx + 0D40h], ebx
mov dword ptr [ecx + 0CF4h], 01F5h
mov dword ptr [ecx + 0CF8h], eax
mov dword ptr [ecx + 0CFCh], eax
mov dword ptr [ecx + 0D00h], 03E374AFDh
mov byte ptr [ecx + 0D44h], 1
loc_50a47e:
pop ebx
ret
.text ends
end
