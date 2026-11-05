.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioUtility22GetRandomNumberInRangeEii:near
extern _ZN20CAERadioTrackManager20m_nIdentIndexHistoryE:byte
extern _ZN6CStats12GetStatValueEt:near
extern fZero:byte
extern gRadioIdents:byte
extern unk_8c8fb4:byte
public _ZN20CAERadioTrackManager16ChooseIdentIndexEa
public loc_4e94e1
public loc_4e9522
public loc_4e9540
public loc_4e954c
public loc_4e955a
public loc_4e955e
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager16ChooseIdentIndexEa:
push ebx
mov bl, byte ptr [esp + 8]
push ebp
movsx ebp, bl
mov ecx, dword ptr [ebp*8 + gRadioIdents]
or eax, 0FFFFFFFFh
cmp ecx, 0782h
je near ptr loc_4e955e
push esi
push edi
loc_4e94e1:
mov eax, dword ptr [ebp*8 + unk_8c8fb4]
mov ecx, dword ptr [ebp*8 + gRadioIdents]
push eax
push ecx
call near ptr _ZN15CAEAudioUtility22GetRandomNumberInRangeEii
add esp, 8
cmp bl, 6
mov edi, eax
jne short loc_4e9522
cmp edi, 044Ch
jne short loc_4e9522
push 0152h
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr ds:[fZero]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_4e94e1
loc_4e9522:
mov eax, dword ptr [ebp*8 + gRadioIdents]
mov esi, dword ptr [ebp*8 + unk_8c8fb4]
sub esi, eax
mov eax, ebp
xor edx, edx
shl eax, 5
dec esi
add eax, offset _ZN20CAERadioTrackManager20m_nIdentIndexHistoryE
nop
loc_4e9540:
cmp esi, 8
mov ecx, 8
jg short loc_4e954c
mov ecx, esi
loc_4e954c:
cmp edx, ecx
jge short loc_4e955a
cmp edi, dword ptr [eax]
je short loc_4e94e1
inc edx
add eax, 4
jmp short loc_4e9540
loc_4e955a:
mov eax, edi
pop edi
pop esi
loc_4e955e:
pop ebp
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
