.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_48e180
public loc_48e1ab
.text segment byte public use32 'CODE'
sub_48e180:
mov eax, dword ptr [ecx]
cmp eax, 8
jge short loc_48e1ab
lea eax, [eax + eax*2]
lea edx, [ecx + eax*4 + 4]
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr [eax]
mov dword ptr [edx], esi
mov esi, dword ptr [eax + 4]
mov dword ptr [edx + 4], esi
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
inc dword ptr [ecx]
mov al, 1
pop esi
ret 4
loc_48e1ab:
xor al, al
ret 4
.text ends
end
