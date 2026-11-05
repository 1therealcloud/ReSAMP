.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZNK16CPedIntelligence14FindTaskByTypeEi:near
public sub_661d30
public loc_661d6a
.text segment byte public use32 'CODE'
sub_661d30:
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
mov eax, dword ptr [eax + 0A4h]
add esp, 4
test eax, eax
je short loc_661d6a
mov eax, dword ptr [eax + 047Ch]
push 051Dh
mov ecx, eax
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
je short loc_661d6a
or byte ptr [eax + 02Ch], 4
mov word ptr [eax + 02Ah], 0
loc_661d6a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
