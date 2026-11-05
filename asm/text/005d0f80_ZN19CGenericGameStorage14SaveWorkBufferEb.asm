.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern PcSaveHelper:byte
extern _ZN19CGenericGameStorage10ms_bFailedE:byte
extern _ZN19CGenericGameStorage11ms_CheckSumE:byte
extern _ZN19CGenericGameStorage13ms_FileHandleE:byte
extern _ZN19CGenericGameStorage13ms_WorkBufferE:byte
extern _ZN19CGenericGameStorage16ms_ValidSaveNameE:byte
extern _ZN19CGenericGameStorage16ms_WorkBufferPosE:byte
extern _ZN19CGenericGameStorage17ms_WorkBufferSizeE:byte
extern _ZN8CFileMgr17GetErrorReadWriteEi:near
extern _ZN8CFileMgr5WriteEiPci:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZdaPv:near
extern strncpy:near
extern unk_c16030:byte
public _ZN19CGenericGameStorage14SaveWorkBufferEb
public loc_5d0f8c
public loc_5d0fb0
public loc_5d0fc8
public loc_5d0fee
public loc_5d100b
public loc_5d1047
public loc_5d104b
public loc_5d1071
public loc_5d108d
.text segment byte public use32 'CODE'
_ZN19CGenericGameStorage14SaveWorkBufferEb:
mov al, byte ptr ds:[_ZN19CGenericGameStorage10ms_bFailedE]
test al, al
je short loc_5d0f8c
xor al, al
ret
loc_5d0f8c:
mov ecx, dword ptr ds:[_ZN19CGenericGameStorage17ms_WorkBufferSizeE]
test ecx, ecx
push esi
jbe near ptr loc_5d1047
mov edx, dword ptr ds:[_ZN19CGenericGameStorage13ms_WorkBufferE]
xor eax, eax
test ecx, ecx
jbe short loc_5d0fc8
push edi
jmp short loc_5d0fb0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5d0fb0:
movzx esi, byte ptr [edx + eax*1]
mov edi, dword ptr ds:[_ZN19CGenericGameStorage11ms_CheckSumE]
add edi, esi
inc eax
cmp eax, ecx
mov dword ptr ds:[_ZN19CGenericGameStorage11ms_CheckSumE], edi
jb short loc_5d0fb0
pop edi
loc_5d0fc8:
mov al, byte ptr [esp + 8]
test al, al
je short loc_5d100b
cmp ecx, 0C7FCh
jbe short loc_5d0fee
push 0
call near ptr _ZN19CGenericGameStorage14SaveWorkBufferEb
mov ecx, dword ptr ds:[_ZN19CGenericGameStorage17ms_WorkBufferSizeE]
mov edx, dword ptr ds:[_ZN19CGenericGameStorage13ms_WorkBufferE]
add esp, 4
loc_5d0fee:
mov eax, dword ptr ds:[_ZN19CGenericGameStorage11ms_CheckSumE]
mov dword ptr [edx + ecx*1], eax
mov ecx, dword ptr ds:[_ZN19CGenericGameStorage17ms_WorkBufferSizeE]
mov edx, dword ptr ds:[_ZN19CGenericGameStorage13ms_WorkBufferE]
add ecx, 4
mov dword ptr ds:[_ZN19CGenericGameStorage17ms_WorkBufferSizeE], ecx
loc_5d100b:
push ecx
mov ecx, dword ptr ds:[_ZN19CGenericGameStorage13ms_FileHandleE]
push edx
push ecx
call near ptr _ZN8CFileMgr5WriteEiPci
mov edx, dword ptr ds:[_ZN19CGenericGameStorage13ms_FileHandleE]
push edx
mov esi, eax
call near ptr _ZN8CFileMgr17GetErrorReadWriteEi
add esp, 010h
test eax, eax
jne short loc_5d104b
mov eax, dword ptr ds:[_ZN19CGenericGameStorage17ms_WorkBufferSizeE]
cmp esi, eax
jne short loc_5d104b
add dword ptr ds:[_ZN19CGenericGameStorage16ms_WorkBufferPosE], eax
mov dword ptr ds:[_ZN19CGenericGameStorage17ms_WorkBufferSizeE], 0
loc_5d1047:
mov al, 1
pop esi
ret
loc_5d104b:
mov eax, dword ptr ds:[_ZN19CGenericGameStorage13ms_WorkBufferE]
test eax, eax
mov dword ptr ds:[PcSaveHelper], 0Bh
je short loc_5d1071
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr ds:[_ZN19CGenericGameStorage13ms_WorkBufferE], 0
loc_5d1071:
mov eax, dword ptr ds:[_ZN19CGenericGameStorage13ms_FileHandleE]
push eax
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
test eax, eax
je short loc_5d108d
mov dword ptr ds:[PcSaveHelper], 6
loc_5d108d:
push 0103h
push offset _ZN19CGenericGameStorage16ms_ValidSaveNameE
push offset unk_c16030
call near ptr strncpy
add esp, 0Ch
mov byte ptr ds:[_ZN19CGenericGameStorage10ms_bFailedE], 1
xor al, al
pop esi
ret
db 090h
.text ends
end
