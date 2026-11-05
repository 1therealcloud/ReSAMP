.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern aCannotFindFxSy:byte
extern sprintf:near
public _ZN11FxManager_c14FindFxSystemBPEPc
public loc_4a9382
public loc_4a938e
public loc_4a93a3
.text segment byte public use32 'CODE'
_ZN11FxManager_c14FindFxSystemBPEPc:
sub esp, 080h
push esi
push edi
mov edi, dword ptr [esp + 08Ch]
push edi
mov esi, ecx
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov ecx, eax
mov eax, dword ptr [esi]
add esp, 4
test eax, eax
je short loc_4a938e
loc_4a9382:
cmp ecx, dword ptr [eax + 8]
je short loc_4a93a3
mov eax, dword ptr [eax + 4]
test eax, eax
jne short loc_4a9382
loc_4a938e:
push edi
lea eax, [esp + 0Ch]
push offset aCannotFindFxSy
push eax
call near ptr sprintf
add esp, 0Ch
xor eax, eax
loc_4a93a3:
pop edi
pop esi
add esp, 080h
ret 4
db 090h,090h
.text ends
end
