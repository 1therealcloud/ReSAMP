.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi:near
extern sub_68c9e0:near
public _ZN20CTaskComplexCopInCar18CreateFirstSubTaskEP4CPed
public loc_68fa31
.text segment byte public use32 'CODE'
_ZN20CTaskComplexCopInCar18CreateFirstSubTaskEP4CPed:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
mov ecx, dword ptr [edi + 047Ch]
push 6
call near ptr _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
mov al, 1
jne short loc_68fa31
or byte ptr [esi + 030h], al
loc_68fa31:
mov cl, byte ptr [esi + 030h]
push edi
db 084h,0C8h ; test al, cl
push 02C5h
mov ecx, esi
call near ptr sub_68c9e0
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
