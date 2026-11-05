.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN24CControllerConfigManager42AffectControllerStateOn_ButtonDown_DrivingEi15eControllerTypeR16CControllerState
public loc_52f7d4
public loc_52f7e1
public loc_52f7f2
public loc_52f7ff
public loc_52f80c
public loc_52f819
public loc_52f826
public loc_52f833
public loc_52f840
public loc_52f84d
public loc_52f871
public loc_52f877
public loc_52f89c
public loc_52f8a0
public loc_52f8bf
public loc_52f8c4
public loc_52f8e3
public loc_52f8e6
public loc_52f8f3
public loc_52f900
public loc_52f90d
public loc_52f91a
public loc_52f93d
public loc_52f949
public loc_52f94e
public loc_52f96c
public loc_52f978
public loc_52f996
public loc_52f9a2
public loc_52f9c5
public loc_52f9d1
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager42AffectControllerStateOn_ButtonDown_DrivingEi15eControllerTypeR16CControllerState:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [ecx + eax*8 + 0DB0h]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
push edi
cmp edx, esi
mov edx, dword ptr [esp + 01Ch]
mov edi, 0FFh
jne short loc_52f7d4
mov word ptr [edx + 022h], di
loc_52f7d4:
cmp dword ptr [ecx + eax*8 + 0DD0h], esi
jne short loc_52f7e1
mov word ptr [edx + 8], di
loc_52f7e1:
cmp dword ptr [ecx + eax*8 + 0FF0h], esi
jne short loc_52f7f2
mov word ptr [edx + 0Ah], di
mov word ptr [edx + 0Eh], di
loc_52f7f2:
cmp dword ptr [ecx + eax*8 + 0FB0h], esi
jne short loc_52f7ff
mov word ptr [edx + 0Ah], di
loc_52f7ff:
cmp dword ptr [ecx + eax*8 + 0FD0h], esi
jne short loc_52f80c
mov word ptr [edx + 0Eh], di
loc_52f80c:
cmp dword ptr [ecx + eax*8 + 01010h], esi
jne short loc_52f819
mov word ptr [edx + 02Ch], di
loc_52f819:
cmp dword ptr [ecx + eax*8 + 0F10h], esi
jne short loc_52f826
mov word ptr [edx + 024h], di
loc_52f826:
cmp dword ptr [ecx + eax*8 + 0F50h], esi
jne short loc_52f833
mov word ptr [edx + 0Ch], di
loc_52f833:
cmp dword ptr [ecx + eax*8 + 0E70h], esi
jne short loc_52f840
mov word ptr [edx + 020h], di
loc_52f840:
cmp dword ptr [ecx + eax*8 + 0E90h], esi
jne short loc_52f84d
mov word ptr [edx + 01Ch], di
loc_52f84d:
mov ebp, dword ptr [ecx + eax*8 + 0E30h]
xor ebx, ebx
cmp ebp, esi
jne short loc_52f877
cmp byte ptr [eax + ecx*1 + 012D4h], bl
je short loc_52f871
mov word ptr [edx + 2], bx
mov byte ptr [eax + ecx*1 + 012D4h], 1
jmp short loc_52f877
loc_52f871:
mov word ptr [edx + 2], 0FF80h
loc_52f877:
cmp dword ptr [ecx + eax*8 + 0E50h], esi
mov ebp, 080h
jne short loc_52f8a0
cmp byte ptr [eax + ecx*1 + 012D4h], bl
je short loc_52f89c
mov word ptr [edx + 2], bx
mov byte ptr [eax + ecx*1 + 012D4h], 1
jmp short loc_52f8a0
loc_52f89c:
mov word ptr [edx + 2], bp
loc_52f8a0:
cmp dword ptr [ecx + eax*8 + 0DF0h], esi
jne short loc_52f8c4
cmp byte ptr [eax + ecx*1 + 012D0h], bl
je short loc_52f8bf
mov word ptr [edx], bx
mov byte ptr [eax + ecx*1 + 012D0h], 1
jmp short loc_52f8c4
loc_52f8bf:
mov word ptr [edx], 0FF80h
loc_52f8c4:
cmp dword ptr [ecx + eax*8 + 0E10h], esi
jne short loc_52f8e6
cmp byte ptr [eax + ecx*1 + 012D0h], bl
je short loc_52f8e3
mov word ptr [edx], bx
mov byte ptr [eax + ecx*1 + 012D0h], 1
jmp short loc_52f8e6
loc_52f8e3:
mov word ptr [edx], bp
loc_52f8e6:
cmp dword ptr [ecx + eax*8 + 0EB0h], esi
jne short loc_52f8f3
mov word ptr [edx + 010h], di
loc_52f8f3:
cmp dword ptr [ecx + eax*8 + 0ED0h], esi
jne short loc_52f900
mov word ptr [edx + 012h], di
loc_52f900:
cmp dword ptr [ecx + eax*8 + 0EF0h], esi
jne short loc_52f90d
mov word ptr [edx + 02Eh], di
loc_52f90d:
cmp dword ptr [ecx + eax*8 + 0F30h], esi
jne short loc_52f91a
mov word ptr [edx + 026h], di
loc_52f91a:
cmp dword ptr [ecx + eax*8 + 01030h], esi
jne short loc_52f949
cmp word ptr [edx + 4], bp
je short loc_52f93d
cmp byte ptr [eax + ecx*1 + 012D8h], bl
jne short loc_52f93d
mov edi, 0FFFFFF80h
mov word ptr [edx + 4], di
jmp short loc_52f94e
loc_52f93d:
mov word ptr [edx + 4], bx
mov byte ptr [eax + ecx*1 + 012D8h], 1
loc_52f949:
mov edi, 0FFFFFF80h
loc_52f94e:
cmp dword ptr [ecx + eax*8 + 01050h], esi
jne short loc_52f978
cmp word ptr [edx + 4], di
je short loc_52f96c
cmp byte ptr [eax + ecx*1 + 012D8h], bl
jne short loc_52f96c
mov word ptr [edx + 4], bp
jmp short loc_52f978
loc_52f96c:
mov word ptr [edx + 4], bx
mov byte ptr [eax + ecx*1 + 012D8h], 1
loc_52f978:
cmp dword ptr [ecx + eax*8 + 01070h], esi
jne short loc_52f9a2
cmp word ptr [edx + 6], di
je short loc_52f996
cmp byte ptr [eax + ecx*1 + 012DCh], bl
jne short loc_52f996
mov word ptr [edx + 6], bp
jmp short loc_52f9a2
loc_52f996:
mov word ptr [edx + 6], bx
mov byte ptr [eax + ecx*1 + 012DCh], 1
loc_52f9a2:
cmp dword ptr [ecx + eax*8 + 01090h], esi
jne short loc_52f9d1
cmp word ptr [edx + 6], bp
je short loc_52f9c5
cmp byte ptr [eax + ecx*1 + 012DCh], bl
jne short loc_52f9c5
mov word ptr [edx + 6], di
pop edi
pop esi
pop ebp
pop ebx
ret 0Ch
loc_52f9c5:
mov word ptr [edx + 6], bx
mov byte ptr [eax + ecx*1 + 012DCh], 1
loc_52f9d1:
pop edi
pop esi
pop ebp
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
