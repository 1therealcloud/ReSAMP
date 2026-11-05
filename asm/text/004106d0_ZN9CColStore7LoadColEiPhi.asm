.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CFileLoader17LoadCollisionFileEPhjh:near
extern _ZN11CFileLoader26LoadCollisionFileFirstTimeEPhjh:near
extern _ZN9CColStore11ms_pColPoolE:byte
public _ZN9CColStore7LoadColEiPhi
public loc_4106e8
public loc_4106f1
public loc_41070d
public loc_41071c
public loc_41072a
.text segment byte public use32 'CODE'
_ZN9CColStore7LoadColEiPhi:
mov ecx, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [edx + eax*1], 0
push esi
jns short loc_4106e8
xor esi, esi
jmp short loc_4106f1
loc_4106e8:
mov edx, dword ptr [ecx]
mov esi, eax
imul esi, esi, 02Ch
add esi, edx
loc_4106f1:
mov cx, word ptr [esi + 022h]
cmp cx, word ptr [esi + 024h]
push eax
jle short loc_41070d
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
push edx
push eax
call near ptr _ZN11CFileLoader26LoadCollisionFileFirstTimeEPhjh
jmp short loc_41071c
loc_41070d:
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 010h]
push ecx
push edx
call near ptr _ZN11CFileLoader17LoadCollisionFileEPhjh
loc_41071c:
add esp, 0Ch
test al, al
je short loc_41072a
mov al, 1
mov byte ptr [esi + 028h], al
pop esi
ret
loc_41072a:
pop esi
xor al, al
ret
db 090h,090h
.text ends
end
