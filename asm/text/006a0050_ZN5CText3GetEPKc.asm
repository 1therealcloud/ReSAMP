.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern GxtErrorString:byte
extern _ZN5CGame16bMissionPackGameE:byte
extern _ZN9CKeyArray6SearchEPKcPh:near
extern gta_empty_string:byte
extern sprintf:near
public _ZN5CText3GetEPKc
public loc_6a008d
public loc_6a009b
public loc_6a00b1
public loc_6a00bd
public loc_6a00c7
public loc_6a00e5
.text segment byte public use32 'CODE'
_ZN5CText3GetEPKc:
sub esp, 020h
push esi
push edi
mov edi, dword ptr [esp + 02Ch]
mov al, byte ptr [edi]
cmp al, 020h
mov esi, ecx
mov byte ptr [esp + 0Bh], 0
je short loc_6a00bd
test al, al
je short loc_6a00bd
lea eax, [esp + 0Bh]
push eax
push edi
call near ptr _ZN9CKeyArray6SearchEPKcPh
mov cl, byte ptr [esp + 0Bh]
test cl, cl
jne short loc_6a00e5
mov al, byte ptr ds:[_ZN5CGame16bMissionPackGameE]
test al, al
je short loc_6a008d
mov al, byte ptr [esi + 023h]
test al, al
jne short loc_6a009b
loc_6a008d:
mov al, byte ptr [esi + 021h]
test al, al
je short loc_6a00b1
mov al, byte ptr [esi + 023h]
test al, al
je short loc_6a00b1
loc_6a009b:
lea ecx, [esp + 0Bh]
push ecx
push edi
lea ecx, [esi + 010h]
call near ptr _ZN9CKeyArray6SearchEPKcPh
mov cl, byte ptr [esp + 0Bh]
test cl, cl
jne short loc_6a00e5
loc_6a00b1:
push offset gta_empty_string
lea edx, [esp + 010h]
push edx
jmp short loc_6a00c7
loc_6a00bd:
push offset gta_empty_string
lea eax, [esp + 010h]
push eax
loc_6a00c7:
call near ptr sprintf
lea esi, [esp + 014h]
mov edi, offset GxtErrorString
mov ecx, 6
rep movsd
add esp, 8
movsb
mov eax, offset GxtErrorString
loc_6a00e5:
pop edi
pop esi
add esp, 020h
ret 4
db 090h,090h,090h
.text ends
end
