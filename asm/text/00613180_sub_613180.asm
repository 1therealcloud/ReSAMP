.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CPopulation24ChooseCivilianOccupationEbbiiibbbPc:near
extern _ZN8CWeather13WeatherRegionE:byte
extern _rand:near
public sub_613180
public loc_6131b5
public loc_6131bf
public loc_613214
public loc_613240
public loc_613245
public loc_613252
.text segment byte public use32 'CODE'
sub_613180:
sub esp, 8
cmp word ptr ds:[_ZN8CWeather13WeatherRegionE], 2
mov byte ptr [esp + 4], 1
db 0C6h,044h,024h,00h,00h ; mov byte ptr [esp], 0
jne short loc_6131bf
call near ptr _rand
test al, 010h
je short loc_6131bf
call near ptr _rand
test al, 020h
je short loc_6131b5
db 0C6h,044h,024h,00h,01h ; mov byte ptr [esp], 1
mov byte ptr [esp + 4], 1
jmp short loc_6131bf
loc_6131b5:
db 0C6h,044h,024h,00h,00h ; mov byte ptr [esp], 0
mov byte ptr [esp + 4], 0
loc_6131bf:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 014h]
push 0
push 0
push 1
push 0
push -1
push -1
push -1
push esi
push edi
call near ptr _ZN11CPopulation24ChooseCivilianOccupationEbbiiibbbPc
mov ebp, dword ptr [esp + 040h]
mov ebx, dword ptr [esp + 044h]
add esp, 024h
test eax, eax
mov dword ptr [ebp], eax
jl short loc_613214
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [ecx + 02Ch]
push 0
push 0
push 1
push 0
push ecx
push eax
push -1
push edi
push esi
call near ptr _ZN11CPopulation24ChooseCivilianOccupationEbbiiibbbPc
add esp, 024h
mov dword ptr [ebx], eax
loc_613214:
mov ecx, dword ptr [ebx]
test ecx, ecx
jl short loc_613245
mov edx, dword ptr [ebp]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 02Ch]
mov ecx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, 028h
cmp eax, edx
je short loc_613240
cmp dword ptr [ecx + 02Ch], edx
jne short loc_613252
cmp eax, edx
jne short loc_613245
loc_613240:
cmp dword ptr [ecx + 02Ch], edx
je short loc_613252
loc_613245:
mov dword ptr [ebx], 0FFFFFFFFh
mov dword ptr [ebp], 0FFFFFFFFh
loc_613252:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
