.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern unk_859d9c:byte
public _ZN17CScriptsForBrains17AddNewScriptBrainEsstaaf
public loc_46a935
public loc_46a94a
public loc_46a94c
public loc_46a955
public loc_46a9a8
public loc_46a9af
.text segment byte public use32 'CODE'
_ZN17CScriptsForBrains17AddNewScriptBrainEsstaaf:
push ebx
xor bl, bl
xor dl, dl
loc_46a935:
test bl, bl
jne short loc_46a955
movzx eax, dl
lea eax, [eax + eax*4]
cmp word ptr [ecx + eax*4], -1
jne short loc_46a94a
mov bl, 1
jmp short loc_46a94c
loc_46a94a:
inc dl
loc_46a94c:
cmp dl, 046h
jb short loc_46a935
test bl, bl
je short loc_46a9af
loc_46a955:
fld dword ptr [esp + 01Ch]
movzx eax, dl
fcomp dword ptr ds:[fZero]
lea edx, [eax + eax*4]
mov ax, word ptr [esp + 8]
lea ecx, [ecx + edx*4]
mov dx, word ptr [esp + 0Ch]
mov word ptr [ecx], ax
mov ax, word ptr [esp + 010h]
mov word ptr [ecx + 0Eh], ax
mov al, byte ptr [esp + 018h]
mov byte ptr [ecx + 3], al
mov word ptr [ecx + 0Ch], dx
mov dl, byte ptr [esp + 014h]
fnstsw ax
test ah, 041h
mov byte ptr [ecx + 2], dl
mov byte ptr [ecx + 4], 1
jp short loc_46a9a8
mov edx, dword ptr ds:[unk_859d9c]
mov dword ptr [ecx + 8], edx
pop ebx
ret 018h
loc_46a9a8:
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 8], eax
loc_46a9af:
pop ebx
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
