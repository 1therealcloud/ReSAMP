.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPopCycle15m_pCurrZoneInfoE:byte
extern sub_406f50:near
extern unk_969159:byte
extern unk_96915c:byte
extern unk_96915e:byte
extern unk_96915f:byte
extern unk_969176:byte
extern unk_96917b:byte
extern unk_c0bc70:byte
extern unk_c0bc74:byte
extern unk_c0bc78:byte
public _ZN10CStreaming29IsCarModelNeededInCurrentZoneEi
public loc_407ddf
public loc_407df9
public loc_407e13
public loc_407e2d
public loc_407e47
public loc_407e61
public loc_407e7b
public loc_407eac
public loc_407ebf
public loc_407ecb
public loc_407ee1
public loc_407ef1
.text segment byte public use32 'CODE'
_ZN10CStreaming29IsCarModelNeededInCurrentZoneEi:
push ebx
mov ebx, dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE]
test ebx, ebx
jne short loc_407ddf
xor al, al
pop ebx
ret
loc_407ddf:
mov al, byte ptr ds:[unk_969159]
test al, al
je short loc_407df9
mov eax, dword ptr [esp + 8]
push eax
push 4
call near ptr sub_406f50
add esp, 8
pop ebx
ret
loc_407df9:
mov al, byte ptr ds:[unk_96917b]
test al, al
je short loc_407e13
mov ecx, dword ptr [esp + 8]
push ecx
push 3
call near ptr sub_406f50
add esp, 8
pop ebx
ret
loc_407e13:
mov al, byte ptr ds:[unk_96915e]
test al, al
je short loc_407e2d
mov edx, dword ptr [esp + 8]
push edx
push 01Eh
call near ptr sub_406f50
add esp, 8
pop ebx
ret
loc_407e2d:
mov al, byte ptr ds:[unk_96915f]
test al, al
je short loc_407e47
mov eax, dword ptr [esp + 8]
push eax
push 01Fh
call near ptr sub_406f50
add esp, 8
pop ebx
ret
loc_407e47:
mov al, byte ptr ds:[unk_96915c]
test al, al
je short loc_407e61
mov ecx, dword ptr [esp + 8]
push ecx
push 020h
call near ptr sub_406f50
add esp, 8
pop ebx
ret
loc_407e61:
mov al, byte ptr ds:[unk_969176]
test al, al
je short loc_407e7b
mov edx, dword ptr [esp + 8]
push edx
push 021h
call near ptr sub_406f50
add esp, 8
pop ebx
ret
loc_407e7b:
mov eax, dword ptr ds:[unk_c0bc70]
mov ecx, dword ptr ds:[unk_c0bc74]
lea eax, [eax + ecx*2]
lea edx, [eax + eax*4]
xor eax, eax
mov al, byte ptr [ebx + 0Fh]
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
xor esi, esi
push edi
and eax, 01Fh
lea eax, [eax + edx*4]
lea edi, [eax + eax*8]
lea edi, [edi*2 + unk_c0bc78]
lea ebx, [ebx]
loc_407eac:
cmp byte ptr [edi], 0
jbe short loc_407ebf
push ebp
push esi
call near ptr sub_406f50
add esp, 8
test al, al
jne short loc_407ef1
loc_407ebf:
inc esi
inc edi
cmp esi, 012h
jl short loc_407eac
mov esi, 012h
loc_407ecb:
mov al, byte ptr [esi + ebx*1 - 012h]
test al, al
jbe short loc_407ee1
push ebp
push esi
call near ptr sub_406f50
add esp, 8
test al, al
jne short loc_407ef1
loc_407ee1:
inc esi
lea ecx, [esi - 012h]
cmp ecx, 0Ah
jl short loc_407ecb
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
loc_407ef1:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret
db 0D2h,0F3h ; sal bl, cl
db 0A1h,0ECh,08Fh,090h,090h ; mov eax, dword ptr [0x90908fec]
nop
.text ends
end
