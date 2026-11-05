.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CGarage__TidyUpGarage:near
extern CGarage__TidyUpGarageClose:near
extern _ZN10CGameLogic17IsCoopGameGoingOnEv:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN7CGarage6UpdateEi:near
extern _ZN7CReplay4ModeE:byte
extern _ZN8CGarages19bCamShouldBeOutsideE:byte
extern _ZN8CGarages8aGaragesE:byte
extern fZero:byte
extern pOldToGarageWeAreIn:byte
extern unk_858a10:byte
extern unk_96c070:byte
extern unk_96c078:byte
extern unk_96c094:byte
extern unk_96ea78:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f844:byte
extern unk_b6f848:byte
public _ZN8CGarages6UpdateEv
public loc_44c906
public loc_44c915
public loc_44c952
public loc_44c978
public loc_44c999
public loc_44c9a5
public loc_44c9ae
public loc_44c9b6
public loc_44c9cf
public loc_44c9f1
public loc_44c9fe
public loc_44ca07
public loc_44ca10
public loc_44ca28
public loc_44ca33
.text segment byte public use32 'CODE'
_ZN8CGarages6UpdateEv:
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
je near ptr loc_44ca33
call near ptr _ZN10CGameLogic17IsCoopGameGoingOnEv
test al, al
jne near ptr loc_44ca33
push esi
mov byte ptr ds:[_ZN8CGarages19bCamShouldBeOutsideE], al
mov eax, dword ptr ds:[unk_b6f844]
push edi
mov dword ptr ds:[pOldToGarageWeAreIn], eax
mov dword ptr ds:[unk_b6f844], 0
mov dword ptr ds:[unk_b6f848], 0
xor edi, edi
mov esi, offset _ZN8CGarages8aGaragesE
loc_44c906:
mov al, byte ptr [esi + 04Ch]
test al, al
je short loc_44c915
push edi
mov ecx, esi
call near ptr _ZN7CGarage6UpdateEi
loc_44c915:
add esi, 0D8h
inc edi
cmp esi, offset unk_96ea78
jl short loc_44c906
mov ecx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
and ecx, 0Fh
cmp cl, 0Ch
pop edi
pop esi
jne near ptr loc_44ca33
mov edx, dword ptr ds:[unk_96ea78]
inc edx
cmp edx, 032h
mov dword ptr ds:[unk_96ea78], edx
jb short loc_44c952
xor edx, edx
mov dword ptr ds:[unk_96ea78], edx
loc_44c952:
imul edx, edx, 0D8h
mov al, byte ptr [edx + unk_96c094]
test al, al
je near ptr loc_44ca33
mov ecx, dword ptr ds:[unk_b6f03c]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_44c978
mov eax, offset unk_b6f02c
loc_44c978:
fld dword ptr [eax]
fsub dword ptr [edx + unk_96c070]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [ecx + 030h]
jp short loc_44c9a5
test ecx, ecx
jne short loc_44c999
mov eax, offset unk_b6f02c
loc_44c999:
fld dword ptr [eax]
fsub dword ptr [edx + unk_96c070]
fchs
jmp short loc_44c9b6
loc_44c9a5:
test ecx, ecx
jne short loc_44c9ae
mov eax, offset unk_b6f02c
loc_44c9ae:
fld dword ptr [eax]
fsub dword ptr [edx + unk_96c070]
loc_44c9b6:
fcomp dword ptr ds:[unk_858a10]
fnstsw ax
test ah, 041h
je short loc_44ca28
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_44c9cf
mov eax, offset unk_b6f02c
loc_44c9cf:
fld dword ptr [eax + 4]
fsub dword ptr [edx + unk_96c078]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
lea eax, [ecx + 030h]
jp short loc_44c9fe
test ecx, ecx
jne short loc_44c9f1
mov eax, offset unk_b6f02c
loc_44c9f1:
fld dword ptr [eax + 4]
fsub dword ptr [edx + unk_96c078]
fchs
jmp short loc_44ca10
loc_44c9fe:
test ecx, ecx
jne short loc_44ca07
mov eax, offset unk_b6f02c
loc_44ca07:
fld dword ptr [eax + 4]
fsub dword ptr [edx + unk_96c078]
loc_44ca10:
fcomp dword ptr ds:[unk_858a10]
fnstsw ax
test ah, 041h
je short loc_44ca28
lea ecx, [edx + _ZN8CGarages8aGaragesE]
jmp near ptr CGarage__TidyUpGarageClose
loc_44ca28:
lea ecx, [edx + _ZN8CGarages8aGaragesE]
jmp near ptr CGarage__TidyUpGarage
loc_44ca33:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
