.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern StationDist:byte
extern _ZN6CTrain13aStationCoorsE:byte
extern _ZN6CTrain20FindClosestTrackNodeE7CVectorPi:near
extern _ZN6CTrain20bDisableRandomTrainsE:byte
extern _ZN6CTrain25ReadAndInterpretTrackFileEPcPP10CTrainNodePiPfi:near
extern _tracksDatLineCount_iNumberOfTrackNodes:byte
extern aDataPathsTra_0:byte
extern aDataPathsTra_1:byte
extern aDataPathsTra_2:byte
extern aDataPathsTrack:byte
extern fRailTrackOneLength:byte
extern pTrackNodes:byte
extern unk_859040:byte
extern unk_8d4940:byte
extern unk_c37ff0:byte
extern unk_c37ff4:byte
extern unk_c37ff8:byte
extern unk_c3800c:byte
extern unk_c38018:byte
extern unk_c3801c:byte
extern unk_c38020:byte
extern unk_c38028:byte
extern unk_c3802c:byte
extern unk_c38030:byte
public _ZN6CTrain10InitTrainsEv
public loc_6f7478
public loc_6f749e
public loc_6f74c4
public loc_6f74ea
public loc_6f7500
.text segment byte public use32 'CODE'
_ZN6CTrain10InitTrainsEv:
push ecx
mov eax, dword ptr ds:[pTrackNodes]
push ebx
xor ebx, ebx
cmp eax, ebx
push esi
push edi
mov byte ptr ds:[_ZN6CTrain20bDisableRandomTrainsE], bl
mov dword ptr ds:[unk_c3800c], ebx
jne short loc_6f7478
push ebx
push offset fRailTrackOneLength
push offset _tracksDatLineCount_iNumberOfTrackNodes
push offset pTrackNodes
push offset aDataPathsTrack
call near ptr _ZN6CTrain25ReadAndInterpretTrackFileEPcPP10CTrainNodePiPfi
add esp, 014h
loc_6f7478:
cmp dword ptr ds:[unk_c38028], ebx
jne short loc_6f749e
push 1
push offset unk_c37ff0
push offset unk_c38018
push offset unk_c38028
push offset aDataPathsTra_0
call near ptr _ZN6CTrain25ReadAndInterpretTrackFileEPcPP10CTrainNodePiPfi
add esp, 014h
loc_6f749e:
cmp dword ptr ds:[unk_c3802c], ebx
jne short loc_6f74c4
push 2
push offset unk_c37ff4
push offset unk_c3801c
push offset unk_c3802c
push offset aDataPathsTra_1
call near ptr _ZN6CTrain25ReadAndInterpretTrackFileEPcPP10CTrainNodePiPfi
add esp, 014h
loc_6f74c4:
cmp dword ptr ds:[unk_c38030], ebx
jne short loc_6f74ea
push 3
push offset unk_c37ff8
push offset unk_c38020
push offset unk_c38030
push offset aDataPathsTra_2
call near ptr _ZN6CTrain25ReadAndInterpretTrackFileEPcPP10CTrainNodePiPfi
add esp, 014h
loc_6f74ea:
mov ebx, dword ptr ds:[pTrackNodes]
mov edi, offset StationDist
mov esi, offset _ZN6CTrain13aStationCoorsE
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6f7500:
lea eax, [esp + 0Ch]
push eax
sub esp, 0Ch
mov ecx, esi
mov eax, dword ptr [ecx]
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], ecx
call near ptr _ZN6CTrain20FindClosestTrackNodeE7CVectorPi
lea edx, [eax + eax*4]
movzx eax, word ptr [ebx + edx*2 + 6]
mov dword ptr [esp + 01Ch], eax
add esi, 0Ch
fild dword ptr [esp + 01Ch]
add esp, 010h
add edi, 4
cmp esi, offset unk_8d4940
fmul dword ptr ds:[unk_859040]
fstp dword ptr [edi - 4]
jl short loc_6f7500
pop edi
pop esi
pop ebx
pop ecx
ret
.text ends
end
