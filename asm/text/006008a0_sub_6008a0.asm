.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN22CEventEditableResponseC2Ev:near
extern _ZN22CEventEditableResponseD2Ev:near
extern __ftol2:near
extern __vt__CEventHealthLow:byte
extern _eh_handler_6008a0:near
extern _vmt_CEvent_86CBE8:byte
extern _vmt_CEvent_86CC30:byte
extern _vmt_CEvent_86CC78:byte
public sub_6008a0
public loc_6008f7
public loc_600935
public loc_600963
public loc_600994
public loc_6009cd
public loc_6009f0
public loc_600a1d
public loc_600a24
public loc_600a43
public loc_600a74
public loc_600a9d
public loc_600ab5
public loc_600af6
public loc_600aff
.text segment byte public use32 'CODE'
sub_6008a0:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_6008a0
push eax
mov dword ptr fs:[0], esp
sub esp, 028h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 044h]
fld dword ptr [esi + 0540h]
push edi
mov ebp, ecx
call near ptr __ftol2
mov byte ptr [ebp + 010h], al
mov eax, dword ptr [esi + 046Ch]
mov edi, 0100h
db 085h,0C7h ; test edi, eax
je short loc_6008f7
mov eax, dword ptr [esi + 058Ch]
test eax, eax
je short loc_6008f7
fld dword ptr [eax + 04C0h]
call near ptr __ftol2
mov byte ptr [ebp + 012h], al
loc_6008f7:
mov eax, dword ptr [esi + 046Ch]
or ebx, 0FFFFFFFFh
db 085h,0C7h ; test edi, eax
jne near ptr loc_600994
mov al, byte ptr [ebp + 011h]
cmp al, 032h
jb short loc_600963
mov al, byte ptr [ebp + 010h]
cmp al, 0Ah
jae short loc_600935
lea ecx, [esp + 010h]
call near ptr _ZN22CEventEditableResponseC2Ev
mov edi, offset _vmt_CEvent_86CBE8
mov dword ptr [esp + 010h], edi
mov dword ptr [esp + 040h], 0
jmp near ptr loc_600a1d
loc_600935:
cmp al, 032h
jae near ptr loc_600a43
lea ecx, [esp + 010h]
call near ptr _ZN22CEventEditableResponseC2Ev
mov edi, offset __vt__CEventHealthLow
mov dword ptr [esp + 010h], edi
push 0
lea edx, [esp + 014h]
mov dword ptr [esp + 044h], 1
push edx
jmp near ptr loc_600a24
loc_600963:
cmp al, 0Ah
jb near ptr loc_600a43
cmp byte ptr [ebp + 010h], 0Ah
jae near ptr loc_600a43
lea ecx, [esp + 010h]
call near ptr _ZN22CEventEditableResponseC2Ev
mov edi, offset _vmt_CEvent_86CBE8
mov dword ptr [esp + 010h], edi
mov dword ptr [esp + 040h], 2
jmp near ptr loc_600a1d
loc_600994:
movzx eax, byte ptr [ebp + 013h]
cmp eax, 0258h
jl short loc_6009f0
movzx eax, byte ptr [ebp + 012h]
cmp eax, 012Ch
jge short loc_6009cd
lea ecx, [esp + 010h]
call near ptr _ZN22CEventEditableResponseC2Ev
mov edi, offset _vmt_CEvent_86CBE8
mov dword ptr [esp + 010h], edi
push 0
lea edx, [esp + 014h]
mov dword ptr [esp + 044h], 3
push edx
jmp short loc_600a24
loc_6009cd:
cmp eax, 0258h
jge short loc_600a43
lea ecx, [esp + 010h]
call near ptr _ZN22CEventEditableResponseC2Ev
mov edi, offset __vt__CEventHealthLow
mov dword ptr [esp + 010h], edi
mov dword ptr [esp + 040h], 4
jmp short loc_600a1d
loc_6009f0:
cmp eax, 012Ch
jl short loc_600a43
movzx edx, byte ptr [ebp + 012h]
cmp edx, 012Ch
jge short loc_600a43
lea ecx, [esp + 010h]
call near ptr _ZN22CEventEditableResponseC2Ev
mov edi, offset _vmt_CEvent_86CBE8
mov dword ptr [esp + 010h], edi
mov dword ptr [esp + 040h], 5
loc_600a1d:
lea ecx, [esp + 010h]
push 0
push ecx
loc_600a24:
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 068h]
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 010h]
mov dword ptr [esp + 010h], edi
mov dword ptr [esp + 040h], ebx
call near ptr _ZN22CEventEditableResponseD2Ev
loc_600a43:
mov al, byte ptr [ebp + 1]
cmp al, 3
ja short loc_600ab5
mov al, byte ptr [ebp]
cmp al, 6
jbe short loc_600a74
lea ecx, [esp + 010h]
call near ptr _ZN22CEventEditableResponseC2Ev
mov edi, offset _vmt_CEvent_86CC78
mov dword ptr [esp + 010h], edi
push 0
lea edx, [esp + 014h]
mov dword ptr [esp + 044h], 6
push edx
jmp short loc_600a9d
loc_600a74:
cmp al, 3
jbe near ptr loc_600aff
lea ecx, [esp + 010h]
call near ptr _ZN22CEventEditableResponseC2Ev
mov edi, offset _vmt_CEvent_86CC30
mov dword ptr [esp + 010h], edi
push 0
lea eax, [esp + 014h]
mov dword ptr [esp + 044h], 7
push eax
loc_600a9d:
mov esi, dword ptr [esi + 047Ch]
lea ecx, [esi + 068h]
call near ptr _ZN11CEventGroup3AddER6CEventb
mov dword ptr [esp + 010h], edi
lea ecx, [esp + 010h]
jmp short loc_600af6
loc_600ab5:
cmp al, 6
ja short loc_600aff
cmp byte ptr [ebp], 6
jbe short loc_600aff
lea ecx, [esp + 024h]
call near ptr _ZN22CEventEditableResponseC2Ev
mov edi, offset _vmt_CEvent_86CC78
mov dword ptr [esp + 024h], edi
mov esi, dword ptr [esi + 047Ch]
push 0
lea ecx, [esp + 028h]
push ecx
lea ecx, [esi + 068h]
mov dword ptr [esp + 048h], 8
call near ptr _ZN11CEventGroup3AddER6CEventb
mov dword ptr [esp + 024h], edi
lea ecx, [esp + 024h]
loc_600af6:
mov dword ptr [esp + 040h], ebx
call near ptr _ZN22CEventEditableResponseD2Ev
loc_600aff:
mov cl, byte ptr [ebp]
mov dl, byte ptr [ebp + 010h]
mov al, byte ptr [ebp + 012h]
pop edi
mov byte ptr [ebp + 1], cl
mov ecx, dword ptr [esp + 034h]
pop esi
mov byte ptr [ebp + 011h], dl
mov byte ptr [ebp + 013h], al
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 034h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
