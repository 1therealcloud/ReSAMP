.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld7PlayersE:byte
extern _ZNK16CPedIntelligence14FindTaskByTypeEi:near
public _sub_455560
public loc_455599
.text segment byte public use32 'CODE'
_sub_455560:
mov eax, dword ptr ds:[_ZN6CWorld7PlayersE]
mov ecx, dword ptr [eax + 047Ch]
push 02BDh
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
jne short loc_455599
mov ecx, dword ptr ds:[_ZN6CWorld7PlayersE]
mov ecx, dword ptr [ecx + 047Ch]
push 0640h
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
jne short loc_455599
mov eax, 1
ret
loc_455599:
xor eax, eax
ret
db 090h,090h,090h,090h
.text ends
end
