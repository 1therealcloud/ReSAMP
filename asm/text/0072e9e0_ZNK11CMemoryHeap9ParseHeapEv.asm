.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer4StopEv:near
extern _ZN6CTimer6UpdateEv:near
extern _ZN8CFileMgr18OpenFileForWritingEPKc:near
extern _ZN8CFileMgr5WriteEiPci:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZNK11CMemoryHeap14IntegrityCheckEv:near
extern a5dk:byte
extern aHeap_txt:byte
extern sprintf:near
extern unk_872aa8:byte
public _ZNK11CMemoryHeap9ParseHeapEv
public loc_72ea15
public loc_72ea2a
public loc_72ea30
public loc_72ea61
public loc_72ea76
public loc_72eaa6
public loc_72eaba
public loc_72ead0
.text segment byte public use32 'CODE'
_ZNK11CMemoryHeap9ParseHeapEv:
sub esp, 018h
push ebx
push ebp
push esi
push edi
mov esi, ecx
push offset aHeap_txt
mov dword ptr [esp + 018h], esi
xor ebx, ebx
call near ptr _ZN8CFileMgr18OpenFileForWritingEPKc
add esp, 4
mov edi, eax
call near ptr _ZN6CTimer4StopEv
mov ecx, esi
call near ptr _ZNK11CMemoryHeap14IntegrityCheckEv
mov ebp, dword ptr [esi]
cmp ebp, dword ptr [esi + 4]
jae near ptr loc_72ead0
loc_72ea15:
mov esi, dword ptr [ebp]
mov al, byte ptr [ebp + 6]
shr esi, 4
inc esi
test al, al
jne short loc_72ea2a
mov byte ptr [esp + 013h], 02Ah
jmp short loc_72ea30
loc_72ea2a:
add al, 040h
mov byte ptr [esp + 013h], al
loc_72ea30:
dec esi
test bl, 03Fh
jne short loc_72ea61
mov eax, ebx
cdq
and edx, 03Fh
add eax, edx
sar eax, 6
push eax
lea eax, [esp + 01Ch]
push offset a5dk
push eax
call near ptr sprintf
push 8
lea ecx, [esp + 028h]
push ecx
push edi
call near ptr _ZN8CFileMgr5WriteEiPci
add esp, 018h
loc_72ea61:
push 1
push offset unk_872aa8
push edi
call near ptr _ZN8CFileMgr5WriteEiPci
add esp, 0Ch
inc ebx
test esi, esi
je short loc_72eaba
loc_72ea76:
test bl, 03Fh
jne short loc_72eaa6
mov eax, ebx
cdq
and edx, 03Fh
add eax, edx
sar eax, 6
push eax
lea edx, [esp + 01Ch]
push offset a5dk
push edx
call near ptr sprintf
push 8
lea eax, [esp + 028h]
push eax
push edi
call near ptr _ZN8CFileMgr5WriteEiPci
add esp, 018h
loc_72eaa6:
push 1
lea ecx, [esp + 017h]
push ecx
push edi
call near ptr _ZN8CFileMgr5WriteEiPci
add esp, 0Ch
inc ebx
dec esi
jne short loc_72ea76
loc_72eaba:
mov edx, dword ptr [ebp]
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [eax + 4]
lea ebp, [edx + ebp*1 + 010h]
cmp ebp, ecx
jb near ptr loc_72ea15
loc_72ead0:
call near ptr _ZN6CTimer6UpdateEv
push edi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
