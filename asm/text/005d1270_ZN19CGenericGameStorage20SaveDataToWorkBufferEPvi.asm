.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage10ms_bFailedE:byte
extern _ZN19CGenericGameStorage13ms_WorkBufferE:byte
extern _ZN19CGenericGameStorage14SaveWorkBufferEb:near
extern _ZN19CGenericGameStorage17ms_WorkBufferSizeE:byte
public _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
public loc_5d127c
public loc_5d12b0
public loc_5d12b6
public loc_5d12cd
public loc_5d12ec
.text segment byte public use32 'CODE'
_ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi:
mov al, byte ptr ds:[_ZN19CGenericGameStorage10ms_bFailedE]
test al, al
je short loc_5d127c
xor al, al
ret
loc_5d127c:
push ebx
mov ebx, dword ptr [esp + 0Ch]
test ebx, ebx
push esi
push edi
jle short loc_5d12ec
mov eax, dword ptr ds:[_ZN19CGenericGameStorage17ms_WorkBufferSizeE]
mov esi, dword ptr [esp + 010h]
lea ecx, [eax + ebx*1]
cmp ecx, 0C800h
jbe short loc_5d12cd
mov edi, 0C800h
sub edi, eax
push edi
push esi
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 8
test al, al
jne short loc_5d12b6
loc_5d12b0:
pop edi
pop esi
xor al, al
pop ebx
ret
loc_5d12b6:
push 0
sub ebx, edi
add esi, edi
call near ptr _ZN19CGenericGameStorage14SaveWorkBufferEb
add esp, 4
test al, al
je short loc_5d12b0
mov eax, dword ptr ds:[_ZN19CGenericGameStorage17ms_WorkBufferSizeE]
loc_5d12cd:
mov edx, dword ptr ds:[_ZN19CGenericGameStorage13ms_WorkBufferE]
lea edi, [edx + eax*1]
mov ecx, ebx
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
add dword ptr ds:[_ZN19CGenericGameStorage17ms_WorkBufferSizeE], ebx
loc_5d12ec:
pop edi
pop esi
mov al, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
