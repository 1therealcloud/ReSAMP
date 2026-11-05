.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern PcSaveHelper:byte
extern _ZN19CGenericGameStorage10ms_FilePosE:byte
extern _ZN19CGenericGameStorage10ms_bFailedE:byte
extern _ZN19CGenericGameStorage13ms_FileHandleE:byte
extern _ZN19CGenericGameStorage13ms_WorkBufferE:byte
extern _ZN19CGenericGameStorage14LoadWorkBufferEv:near
extern _ZN19CGenericGameStorage18OpenFileForReadingEPcj:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZdaPv:near
public _ZN19CGenericGameStorage19CheckDataNotCorruptEiPc
public loc_5d119b
public loc_5d11a5
public loc_5d11b7
public loc_5d11c2
public loc_5d11cb
public loc_5d11d9
public loc_5d11e8
public loc_5d1200
public loc_5d1216
public loc_5d1250
.text segment byte public use32 'CODE'
_ZN19CGenericGameStorage19CheckDataNotCorruptEiPc:
push ecx
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
push ebx
push esi
push eax
xor ebx, ebx
push ecx
xor esi, esi
mov byte ptr [esp + 013h], bl
mov byte ptr ds:[_ZN19CGenericGameStorage10ms_bFailedE], bl
call near ptr _ZN19CGenericGameStorage18OpenFileForReadingEPcj
add esp, 8
test al, al
jne short loc_5d119b
pop esi
pop ebx
pop ecx
ret
loc_5d119b:
push edi
call near ptr _ZN19CGenericGameStorage14LoadWorkBufferEv
test al, al
je short loc_5d11cb
loc_5d11a5:
mov ecx, dword ptr ds:[_ZN19CGenericGameStorage10ms_FilePosE]
xor eax, eax
cmp ecx, ebx
jbe short loc_5d11c2
mov edx, dword ptr ds:[_ZN19CGenericGameStorage13ms_WorkBufferE]
loc_5d11b7:
movzx edi, byte ptr [edx + eax*1]
add esi, edi
inc eax
cmp eax, ecx
jb short loc_5d11b7
loc_5d11c2:
call near ptr _ZN19CGenericGameStorage14LoadWorkBufferEv
test al, al
jne short loc_5d11a5
loc_5d11cb:
cmp dword ptr ds:[PcSaveHelper], ebx
mov al, 1
jne short loc_5d11d9
mov al, byte ptr [esp + 0Fh]
loc_5d11d9:
mov ecx, dword ptr ds:[_ZN19CGenericGameStorage10ms_FilePosE]
cmp ecx, 4
jb short loc_5d11e8
db 03Ah,0C3h ; cmp al, bl
je short loc_5d1216
loc_5d11e8:
mov eax, dword ptr ds:[_ZN19CGenericGameStorage13ms_WorkBufferE]
cmp eax, ebx
je short loc_5d1200
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr ds:[_ZN19CGenericGameStorage13ms_WorkBufferE], ebx
loc_5d1200:
mov edx, dword ptr ds:[_ZN19CGenericGameStorage13ms_FileHandleE]
push edx
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop edi
pop esi
xor al, al
pop ebx
pop ecx
ret
loc_5d1216:
mov eax, dword ptr ds:[_ZN19CGenericGameStorage13ms_WorkBufferE]
movzx edx, byte ptr [eax + ecx*1 - 4]
mov edi, dword ptr [eax + ecx*1 - 4]
push ebp
movzx ebp, byte ptr [eax + ecx*1 - 3]
add edx, ebp
movzx ebp, byte ptr [eax + ecx*1 - 2]
movzx ecx, byte ptr [eax + ecx*1 - 1]
add edx, ebp
add edx, ecx
sub esi, edx
cmp eax, ebx
pop ebp
je short loc_5d1250
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr ds:[_ZN19CGenericGameStorage13ms_WorkBufferE], ebx
loc_5d1250:
mov edx, dword ptr ds:[_ZN19CGenericGameStorage13ms_FileHandleE]
push edx
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
cmp esi, edi
pop edi
pop esi
sete al
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
