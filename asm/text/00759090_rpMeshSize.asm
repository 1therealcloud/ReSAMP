.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rpMeshSize
public loc_7590a9
public loc_7590b3
public loc_7590c5
.text segment byte public use32 'CODE'
__rpMeshSize:
mov eax, dword ptr [esp + 8]
mov edx, 01000000h
mov cl, byte ptr [eax]
cmp cl, 8
jne short loc_7590a9
push esi
mov esi, dword ptr [eax + 8]
db 085h,0F2h ; test edx, esi
pop esi
jne short loc_7590b3
loc_7590a9:
cmp cl, 7
jne short loc_7590c5
test dword ptr [eax + 8], edx
je short loc_7590c5
loc_7590b3:
mov ecx, dword ptr [esp + 4]
xor eax, eax
mov ax, word ptr [ecx + 4]
lea eax, [eax*8 + 0Ch]
ret
loc_7590c5:
mov eax, dword ptr [esp + 4]
xor edx, edx
mov dx, word ptr [eax + 4]
mov eax, dword ptr [eax + 8]
lea ecx, [eax + edx*2]
lea eax, [ecx*4 + 0Ch]
ret
db 090h,090h,090h
.text ends
end
