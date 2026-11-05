.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__DeleteCriticalSection@4:byte
extern _free:near
extern unk_c9c300:byte
extern unk_c9c400:byte
public __ioterm_1
public loc_82c2be
public loc_82c2cc
public loc_82c2dc
public loc_82c2e6
public loc_82c2f5
.text segment byte public use32 'CODE'
__ioterm_1:
push esi
push edi
mov esi, offset unk_c9c300
loc_82c2be:
mov edi, dword ptr [esi]
test edi, edi
je short loc_82c2f5
lea eax, [edi + 0480h]
jmp short loc_82c2e6
loc_82c2cc:
cmp dword ptr [edi + 8], 0
je short loc_82c2dc
lea eax, [edi + 0Ch]
push eax
call dword ptr ds:[__imp__DeleteCriticalSection@4]
loc_82c2dc:
mov eax, dword ptr [esi]
add edi, 024h
add eax, 0480h
loc_82c2e6:
cmp edi, eax
jb short loc_82c2cc
push dword ptr [esi]
call near ptr _free
and dword ptr [esi], 0
pop ecx
loc_82c2f5:
add esi, 4
cmp esi, offset unk_c9c400
jl short loc_82c2be
pop edi
pop esi
ret
.text ends
end
