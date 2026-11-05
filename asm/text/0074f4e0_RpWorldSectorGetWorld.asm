.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9254c:byte
public _RpWorldSectorGetWorld
public loc_74f506
public loc_74f51c
public loc_74f529
public loc_74f52e
public loc_74f53e
public loc_74f54b
public loc_74f54f
public loc_74f555
.text segment byte public use32 'CODE'
_RpWorldSectorGetWorld:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9254c]
sub esp, 0100h
push ebp
lea ebp, [ecx + eax*1 + 4]
push esi
push edi
mov esi, dword ptr [ebp]
cmp esi, ebp
je short loc_74f555
mov edi, dword ptr [esp + 0110h]
loc_74f506:
mov eax, dword ptr [esi - 8]
test byte ptr [eax + 3], 1
je short loc_74f529
cmp edi, eax
jb short loc_74f54f
mov edx, dword ptr [esi - 4]
add edx, eax
cmp edi, edx
jae short loc_74f54f
loc_74f51c:
mov eax, dword ptr [esi - 8]
pop edi
pop esi
pop ebp
add esp, 0100h
ret
loc_74f529:
mov eax, dword ptr [eax + 01Ch]
xor ecx, ecx
loc_74f52e:
cmp dword ptr [eax], 0
jge short loc_74f53e
cmp edi, eax
je short loc_74f51c
mov eax, dword ptr [esp + ecx*4 + 0Ch]
dec ecx
jmp short loc_74f54b
loc_74f53e:
mov edx, eax
mov eax, dword ptr [eax + 8]
inc ecx
mov edx, dword ptr [edx + 0Ch]
mov dword ptr [esp + ecx*4 + 0Ch], edx
loc_74f54b:
test ecx, ecx
jge short loc_74f52e
loc_74f54f:
mov esi, dword ptr [esi]
cmp esi, ebp
jne short loc_74f506
loc_74f555:
pop edi
pop esi
xor eax, eax
pop ebp
add esp, 0100h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
