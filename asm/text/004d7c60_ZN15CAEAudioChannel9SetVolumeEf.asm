.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESmoothFadeThread:byte
extern _ZN19CAESmoothFadeThread11RequestFadeEP9OALSourcefsb:near
extern __ftol2:near
extern sub_4eec80:near
extern unk_858b34:byte
public _ZN15CAEAudioChannel9SetVolumeEf
public loc_4d7cca
public loc_4d7cde
public loc_4d7ce4
public loc_4d7cee
public loc_4d7cf6
.text segment byte public use32 'CODE'
_ZN15CAEAudioChannel9SetVolumeEf:
push ecx
push esi
push edi
mov edi, ecx
mov esi, dword ptr [edi + 8]
test esi, esi
je near ptr loc_4d7cf6
test byte ptr [edi + 05Ch], 1
push ebx
je short loc_4d7cde
fld dword ptr [esp + 014h]
fsub dword ptr [edi + 034h]
call near ptr __ftol2
cdq
xor eax, edx
sub eax, edx
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fcomp dword ptr ds:[unk_858b34]
fnstsw ax
test ah, 041h
jne short loc_4d7cde
fld dword ptr [esp + 014h]
mov ebx, dword ptr [esp + 014h]
fcomp dword ptr [edi + 034h]
mov ecx, offset AESmoothFadeThread
push 0
fnstsw ax
test ah, 041h
jne short loc_4d7cca
push -2
push ebx
push esi
call near ptr _ZN19CAESmoothFadeThread11RequestFadeEP9OALSourcefsb
test al, al
jne short loc_4d7cee
mov eax, dword ptr [edi + 8]
push ebx
push eax
jmp short loc_4d7ce4
loc_4d7cca:
push -1
push ebx
push esi
call near ptr _ZN19CAESmoothFadeThread11RequestFadeEP9OALSourcefsb
test al, al
jne short loc_4d7cee
mov ecx, dword ptr [edi + 8]
push ebx
push ecx
jmp short loc_4d7ce4
loc_4d7cde:
mov edx, dword ptr [esp + 014h]
push edx
push esi
loc_4d7ce4:
mov ecx, offset AESmoothFadeThread
call near ptr sub_4eec80
loc_4d7cee:
mov eax, dword ptr [esp + 014h]
mov dword ptr [edi + 034h], eax
pop ebx
loc_4d7cf6:
pop edi
pop esi
pop ecx
ret 4
db 090h,090h,090h,090h
.text ends
end
