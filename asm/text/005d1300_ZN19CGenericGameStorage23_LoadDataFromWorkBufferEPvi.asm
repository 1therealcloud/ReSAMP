.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage10ms_FilePosE:byte
extern _ZN19CGenericGameStorage10ms_bFailedE:byte
extern _ZN19CGenericGameStorage13ms_WorkBufferE:byte
extern _ZN19CGenericGameStorage14LoadWorkBufferEv:near
extern _ZN19CGenericGameStorage17ms_WorkBufferSizeE:byte
public _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
public loc_5d130c
public loc_5d1342
public loc_5d1348
public loc_5d135a
public loc_5d1379
.text segment byte public use32 'CODE'
_ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:
mov al, byte ptr ds:[_ZN19CGenericGameStorage10ms_bFailedE]
test al, al
je short loc_5d130c
xor al, al
ret
loc_5d130c:
push ebx
mov ebx, dword ptr [esp + 0Ch]
test ebx, ebx
push esi
push edi
jle short loc_5d1379
mov eax, dword ptr ds:[_ZN19CGenericGameStorage17ms_WorkBufferSizeE]
mov edx, dword ptr ds:[_ZN19CGenericGameStorage10ms_FilePosE]
mov edi, dword ptr [esp + 010h]
lea ecx, [eax + ebx*1]
cmp ecx, edx
jbe short loc_5d135a
mov esi, 0C800h
sub esi, eax
push esi
push edi
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 8
test al, al
jne short loc_5d1348
loc_5d1342:
pop edi
pop esi
xor al, al
pop ebx
ret
loc_5d1348:
sub ebx, esi
add edi, esi
call near ptr _ZN19CGenericGameStorage14LoadWorkBufferEv
test al, al
je short loc_5d1342
mov eax, dword ptr ds:[_ZN19CGenericGameStorage17ms_WorkBufferSizeE]
loc_5d135a:
mov edx, dword ptr ds:[_ZN19CGenericGameStorage13ms_WorkBufferE]
lea esi, [edx + eax*1]
mov ecx, ebx
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
add dword ptr ds:[_ZN19CGenericGameStorage17ms_WorkBufferSizeE], ebx
loc_5d1379:
pop edi
pop esi
mov al, 1
pop ebx
ret
db 090h
.text ends
end
