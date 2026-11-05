.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CReplay16FindSizeOfPacketEh:near
extern _ZN7CReplay4ModeE:byte
extern _ZN7CReplay7BuffersE:byte
extern unk_97fb7c:byte
public _ZN7CReplay24FindFirstFocusCoordinateEP7CVector
public loc_45d700
public loc_45d714
public loc_45d72a
public loc_45d73f
.text segment byte public use32 'CODE'
_ZN7CReplay24FindFirstFocusCoordinateEP7CVector:
sub esp, 0Ch
push esi
push edi
mov edi, dword ptr [esp + 018h]
mov dword ptr [esp + 8], 0
mov ecx, dword ptr [esp + 8]
mov eax, edi
mov dword ptr [eax], ecx
mov dword ptr [esp + 0Ch], 0
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esp + 010h], 0
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
xor esi, esi
mov ecx, offset _ZN7CReplay7BuffersE
mov edi, edi
loc_45d700:
mov al, byte ptr [esi + unk_97fb7c]
test al, al
je short loc_45d72a
xor eax, eax
mov al, byte ptr [ecx]
xor edx, edx
test al, al
je short loc_45d72a
loc_45d714:
cmp al, 5
je short loc_45d73f
push eax
call near ptr _ZN7CReplay16FindSizeOfPacketEh
add edx, eax
mov al, byte ptr [edx + ecx*1]
add esp, 4
test al, al
jne short loc_45d714
loc_45d72a:
add ecx, 0186A0h
inc esi
cmp ecx, offset _ZN7CReplay4ModeE
jl short loc_45d700
pop edi
pop esi
add esp, 0Ch
ret
loc_45d73f:
mov eax, dword ptr [edx + ecx*1 + 04Ch]
mov dword ptr [edi], eax
mov eax, dword ptr [edx + ecx*1 + 050h]
mov dword ptr [edi + 4], eax
mov ecx, dword ptr [edx + ecx*1 + 054h]
mov dword ptr [edi + 8], ecx
pop edi
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
