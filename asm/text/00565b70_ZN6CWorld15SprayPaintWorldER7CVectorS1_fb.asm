.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN11CTagManager5IsTagEPK7CEntity:near
extern _ZN11CTagManager8GetAlphaEP7CEntity:near
extern _ZN11CTagManager8SetAlphaEP7CEntityh:near
extern _ZN6CWorld18FindObjectsInRangeERK7CVectorfbPssPP7CEntitybbbbb:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern unk_8cdef0:byte
public _ZN6CWorld15SprayPaintWorldER7CVectorS1_fb
public loc_565bd4
public loc_565c06
public loc_565c4a
public loc_565c5c
public loc_565c66
public loc_565c95
public loc_565ca6
.text segment byte public use32 'CODE'
_ZN6CWorld15SprayPaintWorldER7CVectorS1_fb:
sub esp, 04Ch
mov edx, dword ptr [esp + 058h]
push 0
push 0
push 0
push 0
push 1
lea eax, [esp + 020h]
push eax
mov eax, dword ptr [esp + 068h]
push 0Fh
lea ecx, [esp + 020h]
push ecx
push 0
push edx
push eax
mov byte ptr [esp + 02Fh], 0
mov byte ptr [esp + 02Eh], 0
call near ptr _ZN6CWorld18FindObjectsInRangeERK7CVectorfbPssPP7CEntitybbbbb
mov ax, word ptr [esp + 030h]
add esp, 02Ch
test ax, ax
jle near ptr loc_565ca6
push ebx
mov bl, byte ptr [esp + 060h]
push ebp
mov ebp, dword ptr [esp + 05Ch]
movzx edx, ax
push esi
lea ecx, [esp + 018h]
mov dword ptr [esp + 014h], edx
push edi
mov edi, dword ptr [esp + 018h]
mov dword ptr [esp + 014h], ecx
loc_565bd4:
mov eax, dword ptr [esp + 014h]
mov esi, dword ptr [eax]
push esi
call near ptr _ZN11CTagManager5IsTagEPK7CEntity
add esp, 4
test al, al
je short loc_565c66
mov eax, dword ptr [esi + 014h]
test eax, eax
mov byte ptr [esp + 013h], 1
jne short loc_565c06
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_565c06:
mov eax, dword ptr [esi + 014h]
add eax, 010h
mov ecx, dword ptr [eax]
mov edx, ebp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
push esi
mov dword ptr [edx + 8], eax
call near ptr _ZN11CTagManager8GetAlphaEP7CEntity
add esp, 4
test bl, bl
movzx ax, al
je short loc_565c4a
movsx ecx, word ptr ds:[unk_8cdef0]
movsx edx, ax
add ecx, edx
cmp ecx, 0FFh
mov edi, 0FFh
jg short loc_565c4a
mov edi, ecx
loc_565c4a:
cmp ax, 0FFh
jge short loc_565c5c
cmp di, 0FFh
jne short loc_565c5c
mov byte ptr [esp + 012h], 1
loc_565c5c:
push edi
push esi
call near ptr _ZN11CTagManager8SetAlphaEP7CEntityh
add esp, 8
loc_565c66:
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 018h]
add ecx, 4
dec eax
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], eax
jne near ptr loc_565bd4
mov al, byte ptr [esp + 012h]
test al, al
pop edi
pop esi
pop ebp
pop ebx
je short loc_565c95
mov eax, 2
add esp, 04Ch
ret
loc_565c95:
mov al, byte ptr [esp + 3]
test al, al
je short loc_565ca6
mov eax, 1
add esp, 04Ch
ret
loc_565ca6:
xor eax, eax
add esp, 04Ch
ret
db 090h,090h,090h,090h
.text ends
end
