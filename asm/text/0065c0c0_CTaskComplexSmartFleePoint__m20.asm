.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_65be40:near
extern sub_65be80:near
public CTaskComplexSmartFleePoint__m20
public loc_65c102
public loc_65c118
public loc_65c12e
.text segment byte public use32 'CODE'
CTaskComplexSmartFleePoint__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
sub eax, 0CBh
je short loc_65c118
sub eax, 029h
je short loc_65c102
sub eax, 01D6h
jne short loc_65c12e
mov edi, dword ptr [esp + 0Ch]
push edi
mov ecx, esi
call near ptr sub_65be40
push edi
push 0390h
mov ecx, esi
mov byte ptr [esi + 040h], al
call near ptr sub_65be80
pop edi
pop esi
ret 4
loc_65c102:
mov ecx, dword ptr [esp + 0Ch]
push ecx
push 0516h
mov ecx, esi
call near ptr sub_65be80
pop edi
pop esi
ret 4
loc_65c118:
mov edx, dword ptr [esp + 0Ch]
push edx
push 0F4h
mov ecx, esi
call near ptr sub_65be80
pop edi
pop esi
ret 4
loc_65c12e:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
