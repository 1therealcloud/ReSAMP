.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _sub_5E7A60
public loc_5e7aca
public loc_5e7b0e
.text segment byte public use32 'CODE'
_sub_5E7A60:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 046Ch]
test ah, 6
jne near ptr loc_5e7b0e
mov ecx, dword ptr [esi + 0530h]
cmp ecx, 036h
je near ptr loc_5e7b0e
cmp ecx, 037h
je near ptr loc_5e7b0e
cmp ecx, 03Fh
je short loc_5e7b0e
mov ecx, dword ptr [esi + 0748h]
mov dword ptr [esi + 0530h], 2
cmp ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
jae short loc_5e7b0e
mov ecx, dword ptr [esi + 0738h]
push edi
and eax, 0FFFFFFF7h
lea edi, [esi + 0738h]
or eax, 4
test ecx, ecx
mov dword ptr [esi + 046Ch], eax
je short loc_5e7aca
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_5e7aca:
mov ecx, dword ptr [esp + 0Ch]
push edi
mov dword ptr [edi], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov eax, dword ptr [esi + 0530h]
cmp eax, 032h
mov dword ptr [esi + 073Ch], 0497423F0h
mov dword ptr [esi + 0748h], 0
pop edi
je short loc_5e7b0e
cmp eax, 03Ah
je short loc_5e7b0e
test dword ptr [esi + 046Ch], 04000000h
jne short loc_5e7b0e
and dword ptr [esi + 0528h], 0FFFFFFFDh
loc_5e7b0e:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
