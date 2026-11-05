.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z21RwCameraSetViewWindowP8RwCameraPK5RwV2d:near
extern _Z24RwEngineGetVideoModeInfoP11RwVideoModei:near
extern _Z27RwEngineGetCurrentVideoModev:near
extern unk_c17044:byte
extern unk_c17048:byte
public _Z10CameraSizeP8RwCameraP6RwRectff
public loc_72fcbf
public loc_72fcc7
public loc_72fcdb
public loc_72fce7
public loc_72fcf9
public loc_72fd16
public loc_72fd42
public loc_72fd5a
public loc_72fd7c
.text segment byte public use32 'CODE'
_Z10CameraSizeP8RwCameraP6RwRectff:
sub esp, 034h
push edi
mov edi, dword ptr [esp + 03Ch]
test edi, edi
je near ptr loc_72fd7c
push ebp
push esi
call near ptr _Z27RwEngineGetCurrentVideoModev
push eax
lea eax, [esp + 02Ch]
push eax
call near ptr _Z24RwEngineGetVideoModeInfoP11RwVideoModei
mov eax, dword ptr [edi + 060h]
mov esi, dword ptr [esp + 050h]
mov ecx, dword ptr [eax + 0Ch]
mov ebp, dword ptr [eax + 010h]
add esp, 8
test esi, esi
jne short loc_72fcdb
test byte ptr [esp + 034h], 1
je short loc_72fcbf
mov edx, dword ptr [esp + 028h]
mov dword ptr [esp + 020h], edx
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [esp + 024h], edx
jmp short loc_72fcc7
loc_72fcbf:
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 024h], ebp
loc_72fcc7:
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 018h], 0
lea esi, [esp + 018h]
loc_72fcdb:
mov edx, dword ptr [esi + 8]
cmp ecx, edx
jne short loc_72fce7
cmp ebp, dword ptr [esi + 0Ch]
je short loc_72fcf9
loc_72fce7:
mov ecx, dword ptr [edi + 064h]
mov dword ptr [ecx + 0Ch], edx
mov dword ptr [eax + 0Ch], edx
mov edx, dword ptr [esi + 0Ch]
mov dword ptr [ecx + 010h], edx
mov dword ptr [eax + 010h], edx
loc_72fcf9:
test byte ptr [esp + 034h], 1
je short loc_72fd16
fld dword ptr [esp + 04Ch]
mov eax, dword ptr [esp + 04Ch]
fdiv dword ptr [esp + 050h]
mov dword ptr [esp + 010h], eax
fstp dword ptr [esp + 014h]
jmp short loc_72fd5a
loc_72fd16:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esi + 0Ch]
cmp eax, ecx
mov dword ptr [esp + 044h], eax
mov dword ptr [esp + 0Ch], ecx
jle short loc_72fd42
fild dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [esp + 010h], ecx
fmul dword ptr [esp + 04Ch]
fidiv dword ptr [esp + 044h]
fstp dword ptr [esp + 014h]
jmp short loc_72fd5a
loc_72fd42:
fild dword ptr [esp + 044h]
mov edx, dword ptr [esp + 04Ch]
mov dword ptr [esp + 014h], edx
fmul dword ptr [esp + 04Ch]
fidiv dword ptr [esp + 0Ch]
fstp dword ptr [esp + 010h]
loc_72fd5a:
lea eax, [esp + 010h]
push eax
push edi
call near ptr _Z21RwCameraSetViewWindowP8RwCameraPK5RwV2d
mov ecx, dword ptr [esi + 8]
add esp, 8
mov dword ptr ds:[unk_c17044], ecx
mov edx, dword ptr [esi + 0Ch]
pop esi
mov dword ptr ds:[unk_c17048], edx
pop ebp
loc_72fd7c:
pop edi
add esp, 034h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
