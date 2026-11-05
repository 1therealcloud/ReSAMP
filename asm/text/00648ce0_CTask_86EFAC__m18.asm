.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTask_86EFAC__m18
public loc_648cf5
public loc_648cfa
.text segment byte public use32 'CODE'
CTask_86EFAC__m18:
cmp dword ptr [esp + 8], 2
jne short loc_648cfa
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
je short loc_648cf5
mov dword ptr [eax + 01Ch], 0C47A0000h
loc_648cf5:
mov al, 1
ret 0Ch
loc_648cfa:
xor al, al
ret 0Ch
db 090h
.text ends
end
