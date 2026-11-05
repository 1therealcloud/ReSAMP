.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_509be0:near
extern unk_b6f052:byte
extern unk_b6ff5c:byte
extern unk_b6ff60:byte
extern unk_b6ff64:byte
extern unk_b6ff68:byte
extern unk_b6ff6c:byte
extern unk_b6ff70:byte
extern unk_b6ff74:byte
extern unk_b6ff78:byte
extern unk_b6ff7c:byte
extern unk_b6ff80:byte
extern unk_b6ff84:byte
extern unk_b6ff88:byte
extern unk_b6ff8c:byte
public sub_509df0
public loc_509e2a
public loc_509e56
public loc_509e82
public loc_509e96
public loc_509e9c
public loc_509eb4
public loc_509ec9
public loc_509ecf
public loc_509f28
.text segment byte public use32 'CODE'
sub_509df0:
mov eax, dword ptr ds:[unk_b6ff8c]
sub esp, 0Ch
test al, 1
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 020h]
mov ebx, ecx
jne short loc_509e2a
mov ecx, edi
mov edx, dword ptr [ecx]
mov dword ptr ds:[unk_b6ff80], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr ds:[unk_b6ff84], edx
mov ecx, dword ptr [ecx + 8]
or eax, 1
mov dword ptr ds:[unk_b6ff8c], eax
mov dword ptr ds:[unk_b6ff88], ecx
loc_509e2a:
test al, 2
mov esi, dword ptr [esp + 024h]
jne short loc_509e56
mov edx, esi
mov ecx, dword ptr [edx]
mov dword ptr ds:[unk_b6ff74], ecx
mov ecx, dword ptr [edx + 4]
mov dword ptr ds:[unk_b6ff78], ecx
mov edx, dword ptr [edx + 8]
or eax, 2
mov dword ptr ds:[unk_b6ff8c], eax
mov dword ptr ds:[unk_b6ff7c], edx
loc_509e56:
test al, 4
mov edx, dword ptr [esp + 028h]
jne short loc_509e82
mov ecx, edx
mov ebp, dword ptr [ecx]
mov dword ptr ds:[unk_b6ff68], ebp
mov ebp, dword ptr [ecx + 4]
mov dword ptr ds:[unk_b6ff6c], ebp
mov ecx, dword ptr [ecx + 8]
or eax, 4
mov dword ptr ds:[unk_b6ff8c], eax
mov dword ptr ds:[unk_b6ff70], ecx
loc_509e82:
test al, 8
jne short loc_509e96
mov ecx, dword ptr [esp + 030h]
fld dword ptr [ecx]
or eax, 8
mov dword ptr ds:[unk_b6ff8c], eax
jmp short loc_509e9c
loc_509e96:
fld dword ptr ds:[unk_b6ff64]
loc_509e9c:
test al, 010h
jne short loc_509eb4
mov ecx, dword ptr [esp + 02Ch]
mov ecx, dword ptr [ecx]
or eax, 010h
mov dword ptr ds:[unk_b6ff8c], eax
mov dword ptr ds:[unk_b6ff60], ecx
loc_509eb4:
test al, 020h
mov ebp, dword ptr [esp + 034h]
jne short loc_509ec9
fld dword ptr [ebp]
or eax, 020h
mov dword ptr ds:[unk_b6ff8c], eax
jmp short loc_509ecf
loc_509ec9:
fld dword ptr ds:[unk_b6ff5c]
loc_509ecf:
mov al, byte ptr ds:[unk_b6f052]
test al, al
je short loc_509f28
mov eax, edi
mov ecx, dword ptr [eax]
mov dword ptr ds:[unk_b6ff80], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr ds:[unk_b6ff84], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr ds:[unk_b6ff88], eax
mov ecx, esi
mov eax, dword ptr [ecx]
mov dword ptr ds:[unk_b6ff74], eax
mov eax, dword ptr [ecx + 4]
mov dword ptr ds:[unk_b6ff78], eax
mov ecx, dword ptr [ecx + 8]
mov dword ptr ds:[unk_b6ff7c], ecx
mov eax, edx
mov ecx, dword ptr [eax]
mov dword ptr ds:[unk_b6ff68], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr ds:[unk_b6ff6c], ecx
mov eax, dword ptr [eax + 8]
mov dword ptr ds:[unk_b6ff70], eax
loc_509f28:
fld dword ptr [edi]
lea ecx, [ebx + 0124h]
fsub dword ptr ds:[unk_b6ff80]
fstp dword ptr [esp + 010h]
mov eax, dword ptr [esp + 010h]
fld dword ptr [edi + 4]
fsub dword ptr ds:[unk_b6ff84]
fstp dword ptr [esp + 014h]
fld dword ptr [edi + 8]
fsub dword ptr ds:[unk_b6ff88]
mov dword ptr [ecx], eax
mov eax, dword ptr [esp + 014h]
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 018h]
mov eax, dword ptr [esp + 018h]
mov dword ptr [ecx + 8], eax
fld dword ptr [esi]
fsub dword ptr ds:[unk_b6ff74]
lea ecx, [ebx + 0130h]
fstp dword ptr [esp + 010h]
mov eax, dword ptr [esp + 010h]
fld dword ptr [esi + 4]
fsub dword ptr ds:[unk_b6ff78]
fstp dword ptr [esp + 014h]
fld dword ptr [esi + 8]
fsub dword ptr ds:[unk_b6ff7c]
mov dword ptr [ecx], eax
mov eax, dword ptr [esp + 014h]
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 018h]
mov eax, dword ptr [esp + 018h]
mov dword ptr [ecx + 8], eax
fld dword ptr [edx]
fsub dword ptr ds:[unk_b6ff68]
lea ecx, [ebx + 013Ch]
fstp dword ptr [esp + 010h]
mov eax, dword ptr [esp + 010h]
fld dword ptr [edx + 4]
fsub dword ptr ds:[unk_b6ff6c]
fstp dword ptr [esp + 014h]
fld dword ptr [edx + 8]
fsub dword ptr ds:[unk_b6ff70]
mov dword ptr [ecx], eax
mov eax, dword ptr [esp + 014h]
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 018h]
mov eax, dword ptr [esp + 018h]
mov dword ptr [ecx + 8], eax
fld dword ptr [ebp]
mov ecx, dword ptr [esp + 030h]
fsub st(0), st(1)
lea eax, [ebx + 044h]
push eax
fstp dword ptr [ebx + 074h]
fstp st(0)
fld dword ptr [ecx]
fsub st(0), st(1)
fstp dword ptr [eax]
fstp st(0)
call near ptr sub_509be0
lea eax, [ebx + 040h]
mov ebx, dword ptr [esp + 030h]
fld dword ptr [ebx]
push eax
fsub dword ptr ds:[unk_b6ff60]
fstp dword ptr [eax]
call near ptr sub_509be0
mov eax, dword ptr [edi]
mov dword ptr ds:[unk_b6ff80], eax
mov ecx, dword ptr [edi + 4]
mov dword ptr ds:[unk_b6ff84], ecx
mov eax, dword ptr [edi + 8]
mov dword ptr ds:[unk_b6ff88], eax
mov ecx, dword ptr [esi]
add esp, 8
mov dword ptr ds:[unk_b6ff74], ecx
mov eax, dword ptr [esi + 4]
mov dword ptr ds:[unk_b6ff78], eax
mov ecx, dword ptr [esi + 8]
mov dword ptr ds:[unk_b6ff7c], ecx
mov eax, dword ptr [edx]
mov dword ptr ds:[unk_b6ff68], eax
mov ecx, dword ptr [edx + 4]
mov eax, dword ptr [esp + 030h]
mov dword ptr ds:[unk_b6ff6c], ecx
mov edx, dword ptr [edx + 8]
pop edi
mov dword ptr ds:[unk_b6ff70], edx
mov ecx, dword ptr [eax]
mov eax, dword ptr [ebp]
mov edx, dword ptr [ebx]
pop esi
pop ebp
mov dword ptr ds:[unk_b6ff64], ecx
mov dword ptr ds:[unk_b6ff60], edx
mov dword ptr ds:[unk_b6ff5c], eax
pop ebx
add esp, 0Ch
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
